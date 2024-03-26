From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract: unstable-2023-11-27 -> unstable-2024-03-13
Date: Tue, 26 Mar 2024 11:05:20 +0000
Message-ID: <299001.rc1539017553@nixpkgs.nixlore.dev>
In-Reply-To: <299001.patch.47fe73f5b6c8@nixpkgs.nixlore.dev>
References: <299001@nixpkgs.nixlore.dev> <299001.patch.47fe73f5b6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299001#discussion_r1539017553
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jextract/package.nix b/pkgs/by-name/je/jextract/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper "$out/opt/jextract/bin/jextract" "$out/bin/jextract"
> +  '';
> +
> +  meta = with lib; {

Missing `meta.platforms`
