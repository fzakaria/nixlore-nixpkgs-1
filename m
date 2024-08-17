From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.openstep-parser: init at 2.0.1
Date: Sat, 17 Aug 2024 10:07:54 +0000
Message-ID: <335100.rc1720751941@nixpkgs.nixlore.dev>
In-Reply-To: <335100.patch.0cdca2f803ff@nixpkgs.nixlore.dev>
References: <335100@nixpkgs.nixlore.dev> <335100.patch.0cdca2f803ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335100#discussion_r1720751941
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openstep-parser/default.nix b/pkgs/development/python-modules/openstep-parser/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pythonImportsCheck = [ "openstep_parser" ];
> +
> +  meta = with lib; {
> +    description = "OpenStep plist reader/writer for Python";
> +    homepage = "https://github.com/kronenthaler/openstep-parser";
> +    changelog = "https://github.com/kronenthaler/openstep-parser/blob/master/CHANGELOG.md";
> +    license = licenses.bsd3;

```suggestion
    license = licenses.bsd2;
```
https://github.com/kronenthaler/openstep-parser/blob/2.0.0/LICENSE
