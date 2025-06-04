From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dataclass-csv: init at 1.4.0
Date: Wed, 04 Jun 2025 03:14:46 +0000
Message-ID: <413655.rc2125447126@nixpkgs.nixlore.dev>
In-Reply-To: <413655.patch.87499d4fba47@nixpkgs.nixlore.dev>
References: <413655@nixpkgs.nixlore.dev> <413655.patch.87499d4fba47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413655#discussion_r2125447126
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataclass-csv/default.nix b/pkgs/development/python-modules/dataclass-csv/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "dataclass-csv";
> +  version = "1.4.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "dfurtado";
> +    repo = pname;

```suggestion
    repo = "dataclass-csv";
```
using pname like this is an antipattern because it can break overriding
