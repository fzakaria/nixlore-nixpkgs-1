From: "ejiektpobehuk" <ejiektpobehuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kirsch: init at 0.6.1
Date: Sat, 15 Mar 2025 20:31:59 +0000
Message-ID: <389868.rc1997293632@nixpkgs.nixlore.dev>
In-Reply-To: <389868.rc1997242426@nixpkgs.nixlore.dev>
References: <389868@nixpkgs.nixlore.dev> <389868.rc1997242426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389868#discussion_r1997293632
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirsch/package.nix b/pkgs/by-name/ki/kirsch/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    # create fonts.dir so NixOS xorg module adds to fp
> +    mkfontdir "$misc"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A versatile bitmap font with an organic flair";

Suggestion accepted
