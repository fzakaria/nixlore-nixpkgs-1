From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Thu, 26 Nov 2026 13:03:44 +0000
Message-ID: <405028.rc4708735957@nixpkgs.nixlore.dev>
In-Reply-To: <405028.patch.7f1c504836fe@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.patch.7f1c504836fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r4708735957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phidget22/default.nix b/pkgs/development/python-modules/phidget22/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-lGazwh+9H34SfclZlR5sThLxrfnSDPsaCH4cVQ1JuTk=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
