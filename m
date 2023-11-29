From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkdocs-material: 9.3.1 -> 9.4.14
Date: Wed, 29 Nov 2023 06:57:51 +0000
Message-ID: <270796.rc1408829099@nixpkgs.nixlore.dev>
In-Reply-To: <270796.patch.2eda86c77039@nixpkgs.nixlore.dev>
References: <270796@nixpkgs.nixlore.dev> <270796.patch.2eda86c77039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270796#discussion_r1408829099
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-material/default.nix b/pkgs/development/python-modules/mkdocs-material/default.nix
> @@ -60,6 +62,6 @@ buildPythonPackage rec {
>      description = "Material for mkdocs";

```suggestion
    changelog = "https://github.com/squidfunk/mkdocs-material/blob/${src.rev}/CHANGELOG";
    description = "Material for mkdocs";
```
