From: "HollowMan6" <HollowMan6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-pdf-outline: 0.1.4 -> 0.1.6
Date: Tue, 11 Mar 2025 14:32:18 +0000
Message-ID: <383630.rc1989428570@nixpkgs.nixlore.dev>
In-Reply-To: <383630.rc1988643003@nixpkgs.nixlore.dev>
References: <383630@nixpkgs.nixlore.dev> <383630.rc1988643003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383630#discussion_r1989428570
X-GitHub-Login: HollowMan6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-pdf-outline/package.nix b/pkgs/by-name/md/mdbook-pdf-outline/package.nix
> @@ -5,13 +5,13 @@
>  }:
>  
>  python3Packages.buildPythonApplication rec {
> -  pname = "mdbook-pdf-outline";
> -  version = "0.1.4";
> +  pname = "mdbook_pdf_outline";

Thanks for reviewing! I have added the explanation in the commit description and the PR description:

> Rename `pname` from `mdbook-pdf-outline` to `mdbook_pdf_outline`
> due to PyPI tarball name change. Reference:
>
> - https://pypi.org/project/mdbook-pdf-outline/0.1.4/#files
> - https://pypi.org/project/mdbook-pdf-outline/0.1.6/#files
