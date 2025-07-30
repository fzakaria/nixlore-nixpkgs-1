From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slushload: init at 3
Date: Wed, 30 Jul 2025 14:37:17 +0000
Message-ID: <425229.rc2242928216@nixpkgs.nixlore.dev>
In-Reply-To: <425229.rc2233118068@nixpkgs.nixlore.dev>
References: <425229@nixpkgs.nixlore.dev> <425229.rc2233118068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425229#discussion_r2242928216
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slushload/package.nix b/pkgs/by-name/sl/slushload/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    cp $src/readme.txt $out/share
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Make turbo tape images from .prg files";
> +    homepage = "csdb.dk/release/?id=212586";

fixed @acid-bong
