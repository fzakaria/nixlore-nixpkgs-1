From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fpdf2: init at 2.7.6
Date: Thu, 30 Nov 2023 08:08:26 +0000
Message-ID: <271076.rc1410291625@nixpkgs.nixlore.dev>
In-Reply-To: <271076.patch.748843b8a825@nixpkgs.nixlore.dev>
References: <271076@nixpkgs.nixlore.dev> <271076.patch.748843b8a825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271076#discussion_r1410291625
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fpdf2/default.nix b/pkgs/development/python-modules/fpdf2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  # tests use filesystem
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ fonttools ];
> +
> +  meta = {
> +    homepage = "https://github.com/py-pdf/fpdf2";
> +    description = "Simple PDF generation for Python";

```suggestion
    description = "Simple PDF generation for Python";
    changelog = "https://github.com/py-pdf/fpdf2/blob/${version}/CHANGELOG.md"
```
Adding changelog is helpful for future updates.
