From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyring-pass: init at 0.9.2
Date: Thu, 25 Jan 2024 14:47:06 +0000
Message-ID: <269409.rc1466484028@nixpkgs.nixlore.dev>
In-Reply-To: <269409.patch.6734bc99f7c5@nixpkgs.nixlore.dev>
References: <269409@nixpkgs.nixlore.dev> <269409.patch.6734bc99f7c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269409#discussion_r1466484028
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyring-pass/default.nix b/pkgs/development/python-modules/keyring-pass/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +, nix-update-script
> +}:
> +buildPythonPackage rec {
> +  pname = "keyring-pass";
> +  version = "0.9.2";
> +  disabled = pythonOlder "3.6";
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
```
I don't think that's needed for Python packages.
