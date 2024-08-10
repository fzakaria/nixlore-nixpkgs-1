From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ccextractor: 0.93 -> 0.94-unstable-2024-08-12
Date: Sat, 10 Aug 2024 01:21:25 +0000
Message-ID: <331615.rc1712453878@nixpkgs.nixlore.dev>
In-Reply-To: <331615.patch.9562b3d2af28@nixpkgs.nixlore.dev>
References: <331615@nixpkgs.nixlore.dev> <331615.patch.9562b3d2af28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331615#discussion_r1712453878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccextractor/package.nix b/pkgs/by-name/cc/ccextractor/package.nix
> @@ -2,85 +2,155 @@
> [...]
> +      --replace-fail 'getenv("TESSDATA_PREFIX")' '"${tesseract}/share"'
>    '';
> 
> -  meta = with lib; {
> -    homepage = "https://www.ccextractor.org";
> +  meta = {
> +    homepage = "https://www.ccextractor.org/";
> +    changelog = "${finalAttrs.src.meta.homepage}/blob/${finalAttrs.src.rev}/docs/CHANGES.TXT";

Please use the explicit link, we can way easier click on that
