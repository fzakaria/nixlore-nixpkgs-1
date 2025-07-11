From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Fri, 11 Jul 2025 16:16:52 +0000
Message-ID: <418507.rc2201168327@nixpkgs.nixlore.dev>
In-Reply-To: <418507.patch.7f4d0b069c54@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev> <418507.patch.7f4d0b069c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2201168327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steamworkspy/default.nix b/pkgs/development/python-modules/steamworkspy/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +buildPythonPackage {
> +  pname = "steamworkspy";
> +  version = rev;
> +  format = "setuptools";
> +
> +  inherit src;
> +

```suggestion

  build-system = [ setuptools ];

```
