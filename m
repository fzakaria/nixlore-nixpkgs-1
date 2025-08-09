From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymodbustcp: init at 0.3.0
Date: Sat, 09 Aug 2025 05:24:04 +0000
Message-ID: <424357.rc2264521533@nixpkgs.nixlore.dev>
In-Reply-To: <424357.rc2263807916@nixpkgs.nixlore.dev>
References: <424357@nixpkgs.nixlore.dev> <424357.rc2263807916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424357#discussion_r2264521533
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymodbustcp/default.nix b/pkgs/development/python-modules/pymodbustcp/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "pyModbusTCP" ];
> +
> +  meta = {
> +    description = "A simple Modbus/TCP client library for Python";

The repo description says the same, just
```suggestion
    description = "Simple Modbus/TCP client library for Python";
```
is enough
