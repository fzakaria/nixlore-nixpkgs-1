From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pwndbg: 2022.12.19 -> 2024.02.14
Date: Mon, 08 Apr 2024 05:22:05 +0000
Message-ID: <302057.rc1555237396@nixpkgs.nixlore.dev>
In-Reply-To: <302057.patch.d06a34e95d07@nixpkgs.nixlore.dev>
References: <302057@nixpkgs.nixlore.dev> <302057.patch.d06a34e95d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302057#discussion_r1555237396
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwndbg/default.nix b/pkgs/development/python-modules/pwndbg/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    # This revision relies on the package being imported from within GDB, which
> +    # won't work with pythonImportsCheck.
> +    pythonImportsCheck = [ ];
> +  });
> +in
> +buildPythonPackage rec {
> +  pname = "pwndbg";
> +  version = "2024.02.14 ";

Get a 404 just now:

```suggestion
  version = "2024.02.14";
```
