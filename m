From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Crossfire: fix python breakage, update server and client, add jxclient and editor
Date: Thu, 01 May 2025 02:02:39 +0000
Message-ID: <400098.rc2069766716@nixpkgs.nixlore.dev>
In-Reply-To: <400098.rc2069319343@nixpkgs.nixlore.dev>
References: <400098@nixpkgs.nixlore.dev> <400098.rc2069319343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400098#discussion_r2069766716
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossfire-jxclient/package.nix b/pkgs/by-name/cr/crossfire-jxclient/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  patchPhase = ''
> +    rm -rf sounds
> +    ln -s ${sounds} sounds
> +  '';
> +
> +  buildPhase = ''
> +    gradle :createJar
> +  '';

Done for all packages.
