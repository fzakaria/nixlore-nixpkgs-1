From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.pysqlite3: init at 0.5.2
Date: Mon, 01 Jan 2024 20:14:07 +0000
Message-ID: <278003.rc1439079610@nixpkgs.nixlore.dev>
In-Reply-To: <278003.patch.0af8eaad4448@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev> <278003.patch.0af8eaad4448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003#discussion_r1439079610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pysqlite3";
> +  version = "0.5.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "coleifer";
> +    repo = "pysqlite3";
> +    rev = "${version}";

```suggestion
    rev = version;
```
