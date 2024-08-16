From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python312Packages.aiohomekit: 3.2.1 -> 3.2.2
Date: Fri, 16 Aug 2024 21:42:48 +0000
Message-ID: <333291.rc1720380742@nixpkgs.nixlore.dev>
In-Reply-To: <333291@nixpkgs.nixlore.dev>
References: <333291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333291#discussion_r1720380742
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohomekit/default.nix b/pkgs/development/python-modules/aiohomekit/default.nix
> @@ -30,10 +30,10 @@ buildPythonPackage rec {
> [...]
> -    hash = "sha256-bv+xt6rp3cs8FhAw8b8Que5ABeD5+7z+LOb5C1PbzXI=";
> +    hash = "sha256-SeK0CZesGatPQdwjr4u28m+ZIojlM02GCftX/q8Dg4g=";
>    };
>  
> -  nativeBuildInputs = [ poetry-core ];
> +  build-system = [ poetry-core ];
>  
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
