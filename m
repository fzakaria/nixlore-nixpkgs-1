From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgadmin: 8.1 -> 8.2, python3Packages.webauthn 1.11.1 -> 2.0.0, python3Packages.flask-security-too: fix pydantic issue
Date: Mon, 15 Jan 2024 18:22:45 +0000
Message-ID: <280556.rc1452658087@nixpkgs.nixlore.dev>
In-Reply-To: <280556.patch.03649bfdf238@nixpkgs.nixlore.dev>
References: <280556@nixpkgs.nixlore.dev> <280556.patch.03649bfdf238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280556#discussion_r1452658087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-security-too/default.nix b/pkgs/development/python-modules/flask-security-too/default.nix
> @@ -59,6 +59,15 @@ buildPythonPackage rec {
>      hash = "sha256-we2TquU28qP/ir4eE67J0Nlft/8IL8w7Ny3ypSE5cNk=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # https://github.com/Flask-Middleware/flask-security/pull/901
    (fetchpatch {
```
just for reference
