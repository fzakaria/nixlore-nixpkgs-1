From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fpdf2: init at 2.7.6
Date: Fri, 01 Dec 2023 00:13:38 +0000
Message-ID: <271076.rc1411445369@nixpkgs.nixlore.dev>
In-Reply-To: <271076.rc1410290596@nixpkgs.nixlore.dev>
References: <271076@nixpkgs.nixlore.dev> <271076.rc1410290596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271076#discussion_r1411445369
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fpdf2/default.nix b/pkgs/development/python-modules/fpdf2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ fonttools ];
> +
> +  meta = {
> +    homepage = "https://github.com/py-pdf/fpdf2";
> +    description = "Simple PDF generation for Python";
> +    license = lib.licenses.lgpl3;

how do you determine the licenses for software for nixpkgs? I still can't wrap my head around the legalese 😅
