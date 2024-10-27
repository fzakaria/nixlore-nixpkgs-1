From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfuck-cli: init at 1.0.0
Date: Sun, 27 Oct 2024 14:54:13 +0000
Message-ID: <282655.rc1818117855@nixpkgs.nixlore.dev>
In-Reply-To: <282655.patch.12fb9ba041eb@nixpkgs.nixlore.dev>
References: <282655@nixpkgs.nixlore.dev> <282655.patch.12fb9ba041eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282655#discussion_r1818117855
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainfuck-cli/package.nix b/pkgs/by-name/ra/rainfuck-cli/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "rainfuck-cli";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitLab {
> +    owner = "Oglo12";
> +    repo = "rainfuck-cli";
> +    rev = "dc9a885ef7daa4e4a60133c6114e582378978a85";
> +    hash = "sha256-hQ4xfwii6P3YphxQAwzY9wraNIiae9vyuLSEXq5xL6I=";

```
error: hash mismatch in fixed-output derivation '/nix/store/m49gyiip9bvzip8xj6l4515j4vnf5pnp-rainfuck-cli-1.0.0-vendor.tar.gz.drv':
         specified: sha256-n/ZWMEjSzyOBC9EVtGi9/13GnttCA5oqWlRcqan5gic=
            got:    sha256-nRMjRhrEuXbch7CMJII+VVXlUoC7f/B99dPKbqS3xQI=
```
