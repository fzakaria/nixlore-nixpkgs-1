From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2023.12.1+402 -> 2024.04.1+738
Date: Mon, 27 May 2024 07:26:59 +0000
Message-ID: <310127.rc1615594780@nixpkgs.nixlore.dev>
In-Reply-To: <310127.rc1615364908@nixpkgs.nixlore.dev>
References: <310127@nixpkgs.nixlore.dev> <310127.rc1615364908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310127#discussion_r1615594780
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -135,6 +136,13 @@ in
>        ./pandoc-nix-path.patch
>        ./use-system-quarto.patch
>        ./ignore-etc-os-release.patch
> +
> +      (fetchpatch {

thanks, added it back!
