From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml-sort: init at 0.23.1
Date: Fri, 14 Jun 2024 11:31:44 +0000
Message-ID: <319793.rc1639688903@nixpkgs.nixlore.dev>
In-Reply-To: <319793.patch.6a8f3db202b8@nixpkgs.nixlore.dev>
References: <319793@nixpkgs.nixlore.dev> <319793.patch.6a8f3db202b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319793#discussion_r1639688903
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toml-sort/package.nix b/pkgs/by-name/to/toml-sort/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +let
> +  version = "0.23.1";
> +in
> +python3Packages.buildPythonPackage {
> +  pname = "toml-sort";
> +  inherit version;
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
Help to avoid legacy build.
