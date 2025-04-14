From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pyecore python package
Date: Mon, 14 Apr 2025 21:48:25 +0000
Message-ID: <391036.rc2042991649@nixpkgs.nixlore.dev>
In-Reply-To: <391036.patch.1f09b8d4443f@nixpkgs.nixlore.dev>
References: <391036@nixpkgs.nixlore.dev> <391036.patch.1f09b8d4443f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391036#discussion_r2042991649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyecore/default.nix b/pkgs/development/python-modules/pyecore/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "0.15.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "vdq26G0si26Lgk2duov9vxmNbxK9Ag5qjD3bG8c9bAI=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
