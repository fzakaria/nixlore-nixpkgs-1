From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.texpresso: init
Date: Sat, 30 Mar 2024 07:25:32 +0000
Message-ID: <299977.rc1545190227@nixpkgs.nixlore.dev>
In-Reply-To: <299977.patch.34405fbe2a96@nixpkgs.nixlore.dev>
References: <299977@nixpkgs.nixlore.dev> <299977.patch.34405fbe2a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299977#discussion_r1545190227
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/texpresso/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/texpresso/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +, texpresso
> +}:
> +trivialBuild {
> +  pname = "texpresso";
> +  version = texpresso.version;
> +  src = texpresso.src;
> +
> +  preInstall = ''

Just a nit but I think you want to use `sourceRoot` instead.
