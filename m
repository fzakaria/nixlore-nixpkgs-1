From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.xlwt: Remove nose dependency
Date: Fri, 26 Jul 2024 23:25:01 +0000
Message-ID: <330217.rc1693687247@nixpkgs.nixlore.dev>
In-Reply-To: <330217.patch.b8954a889c2f@nixpkgs.nixlore.dev>
References: <330217@nixpkgs.nixlore.dev> <330217.patch.b8954a889c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330217#discussion_r1693687247
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xlwt/default.nix b/pkgs/development/python-modules/xlwt/default.nix
> @@ -1,49 +1,41 @@
> [...]
>      description = "Library to create spreadsheet files compatible with MS";
>      homepage = "https://github.com/python-excel/xlwt";
> -    license = with licenses; [
> +    license = with lib.licenses; [
>        bsdOriginal
>        bsd3
>        lgpl21Plus
>      ];

Crazy ass moments in FOSS licensing.
