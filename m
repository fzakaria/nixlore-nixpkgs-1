From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Feb 2025 22:55:04 +0000
Message-ID: <374647.rc1958837338@nixpkgs.nixlore.dev>
In-Reply-To: <374647.patch.2fcd77b3af07@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.patch.2fcd77b3af07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958837338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firezone-server/package.nix b/pkgs/by-name/fi/firezone-server/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  esbuild,
> +
> +  mixReleaseName ? "domain", # "domain" "web" or "api"
> +}:
> +
> +beamPackages.mixRelease rec {
> +  pname = "firezone-server-${mixReleaseName}";
> +  version = "unstable-2025-02-17";

```suggestion
  version = "0-unstable-2025-02-17";
```
