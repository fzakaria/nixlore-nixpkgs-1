From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pdfstudio: fix hash mismatch
Date: Thu, 05 Dec 2024 11:42:03 +0000
Message-ID: <360194.rc1871223159@nixpkgs.nixlore.dev>
In-Reply-To: <360194.patch.35b1e02e9f93@nixpkgs.nixlore.dev>
References: <360194@nixpkgs.nixlore.dev> <360194.patch.35b1e02e9f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360194#discussion_r1871223159
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -8,90 +8,118 @@
> [...]
> +      longDescription
> +      pname
> +      program
> +      year
> +      ;
> +    version = "${year}.0.4";
>      src = fetchurl {
>        url = "https://download.qoppa.com/pdfstudio/v${year}/PDFStudio_v${dot2dash version}_linux64.deb";

Also should use webarchive?
