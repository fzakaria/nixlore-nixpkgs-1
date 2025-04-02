From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.swh-export: init at 1.8.0
Date: Wed, 02 Apr 2025 20:07:41 +0000
Message-ID: <395541.rc2025509475@nixpkgs.nixlore.dev>
In-Reply-To: <395541.patch.48ff1824abfa@nixpkgs.nixlore.dev>
References: <395541@nixpkgs.nixlore.dev> <395541.patch.48ff1824abfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395541#discussion_r2025509475
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-orc/package.nix b/pkgs/by-name/ap/apache-orc/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    owner = "apache";
> +    repo = "orc";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Ib02mIUQaLEVwIBv5xdKDyX+FeI8vhh9+5hM7miKwHo=";
> +  };
> +
> +  patches = [
> +    # Patch that add 2 missing imports in source files

```suggestion
    # Patch that adds 2 missing imports in source files
```
