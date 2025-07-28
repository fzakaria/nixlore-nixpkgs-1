From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toolhive: init at 0.0.47
Date: Mon, 28 Jul 2025 14:29:04 +0000
Message-ID: <420384.rc2236731977@nixpkgs.nixlore.dev>
In-Reply-To: <420384.patch.00cc60953c18@nixpkgs.nixlore.dev>
References: <420384@nixpkgs.nixlore.dev> <420384.patch.00cc60953c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420384#discussion_r2236731977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toolhive/package.nix b/pkgs/by-name/to/toolhive/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  # Build only the main CLI and operator binaries
> +  subPackages = [
> +    "cmd/thv"
> +    "cmd/thv-operator"
> +  ];
> +
> +  # Enable tests and sandbox

```suggestion
```
