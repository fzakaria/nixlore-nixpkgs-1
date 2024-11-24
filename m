From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decktape: init at 3.14.0
Date: Sun, 24 Nov 2024 21:40:17 +0000
Message-ID: <357118.rc1855544399@nixpkgs.nixlore.dev>
In-Reply-To: <357118.patch.5cb3a67038e2@nixpkgs.nixlore.dev>
References: <357118@nixpkgs.nixlore.dev> <357118.patch.5cb3a67038e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357118#discussion_r1855544399
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decktape/package.nix b/pkgs/by-name/de/decktape/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +buildNpmPackage rec {
> +  name = "decktape";
> +  version = "3.14.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "astefanutti";
> +    repo = "decktape";
> +    rev = "v{version}";

```suggestion
    rev = "v${version}";
```
Seems like the package was failing to build locally as well?
