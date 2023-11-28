From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyring-pass: init at 0.9.2
Date: Tue, 28 Nov 2023 14:45:12 +0000
Message-ID: <269409.rc1407883130@nixpkgs.nixlore.dev>
In-Reply-To: <269409.patch.6734bc99f7c5@nixpkgs.nixlore.dev>
References: <269409@nixpkgs.nixlore.dev> <269409.patch.6734bc99f7c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269409#discussion_r1407883130
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyring-pass/default.nix b/pkgs/development/python-modules/keyring-pass/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +, poetry-core
> +, pythonOlder
> +}:
> +let
> +  version = "0.8.1";
> +  hash = "sha256-sTvJb67s78XzG0nOAsqIaJnMw7RFPpSVbGPH68sUJKE=";
> +in
> +buildPythonPackage {

```suggestion
buildPythonPackage rec {
```
