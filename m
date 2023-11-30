From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fpdf2: init at 2.7.6
Date: Thu, 30 Nov 2023 08:07:25 +0000
Message-ID: <271076.rc1410290596@nixpkgs.nixlore.dev>
In-Reply-To: <271076.patch.748843b8a825@nixpkgs.nixlore.dev>
References: <271076@nixpkgs.nixlore.dev> <271076.patch.748843b8a825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271076#discussion_r1410290596
X-GitHub-Login: natsukium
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

```suggestion
    license = lib.licenses.lgpl3Only;
```
I guess.
https://github.com/py-pdf/fpdf2/blob/bc44876c9e2b2a96d77ac4d135be01620332c65d/setup.cfg#L17
