From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Fri, 11 Jul 2025 16:16:10 +0000
Message-ID: <418507.rc2201166166@nixpkgs.nixlore.dev>
In-Reply-To: <418507.patch.009e813a4811@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev> <418507.patch.009e813a4811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2201166166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steam/default.nix b/pkgs/development/python-modules/steam/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  protobuf,
> +  gevent-eventemitter,
> +  cachetools,
> +}:
> +buildPythonPackage rec {
> +  pname = "steam";
> +  version = "1.4.4";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
