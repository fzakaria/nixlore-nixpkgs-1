From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Wed, 03 Sep 2025 13:02:30 +0000
Message-ID: <405028.rc2318912909@nixpkgs.nixlore.dev>
In-Reply-To: <405028@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r2318912909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-statemachine/default.nix b/pkgs/development/python-modules/python-statemachine/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "python_statemachine";
> +    inherit version;
> +    sha256 = "0fmrby4c44n8irbf4yw9d4dmf7l13pk7c89sk0mvjc3rwhicv25f";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
