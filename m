From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fpdf2: init at 2.7.6
Date: Fri, 01 Dec 2023 00:23:49 +0000
Message-ID: <271076.rc1411453070@nixpkgs.nixlore.dev>
In-Reply-To: <271076.rc1410290596@nixpkgs.nixlore.dev>
References: <271076@nixpkgs.nixlore.dev> <271076.rc1410290596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271076#discussion_r1411453070
X-GitHub-Login: TomaSajt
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

(here, foo is just a placeholder)
There are certain packages which allow people to distribute a package under license foo v3 or higher, for those you'd do foo3Plus
If only v3 is allowed you'd do foo3Only

foo3 by itself might be a deprecated license, and should be replaced with one the two above
