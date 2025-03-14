From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Fri, 14 Mar 2025 15:39:40 +0000
Message-ID: <376176.rc1995798687@nixpkgs.nixlore.dev>
In-Reply-To: <376176.patch.067b299cf976@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev> <376176.patch.067b299cf976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#discussion_r1995798687
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/friendly-traceback/default.nix b/pkgs/development/python-modules/friendly-traceback/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  stack-data,
> +  six,
> +}:
> +buildPythonPackage rec {
> +  pname = "friendly-traceback";
> +  version = "0.7.61";
> +
> +  format = "setuptools";

```suggestion
  pyproject = true;
```

To use the PEP517 build system instead.
