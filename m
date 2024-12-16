From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook-desktop: init at 0.9.15
Date: Mon, 16 Dec 2024 23:42:42 +0000
Message-ID: <365059.rc1887713621@nixpkgs.nixlore.dev>
In-Reply-To: <365059.patch.9a2a3c16c834@nixpkgs.nixlore.dev>
References: <365059@nixpkgs.nixlore.dev> <365059.patch.9a2a3c16c834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365059#discussion_r1887713621
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lockbook-desktop/package.nix b/pkgs/by-name/lo/lockbook-desktop/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "lockbook-desktop";
> +  version = "0.9.15";
> +
> +  src = fetchFromGitHub {
> +    owner = "lockbook";
> +    repo = "lockbook";
> +    rev = "refs/tags/${version}";

```suggestion
    tag = version;
```
