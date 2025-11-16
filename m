From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ziti: init at v1.5.4
Date: Sun, 16 Nov 2025 01:30:50 +0000
Message-ID: <425154.rc2530812265@nixpkgs.nixlore.dev>
In-Reply-To: <425154.patch.140b5c84c271@nixpkgs.nixlore.dev>
References: <425154@nixpkgs.nixlore.dev> <425154.patch.140b5c84c271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425154#discussion_r2530812265
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziti/package.nix b/pkgs/by-name/zi/ziti/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "openziti";
> +    repo = "ziti";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-u8OMnSUKlOiQtPtJLQrUX6M5IddDTds/77RHcAyhWeQ=";
> +  };
> +
> +  vendorHash = "sha256-P9+trbU6lLv/jMXojI+BwQovsrBwkO+vr/pdJgdx0wo=";
> +

Hello

Could you update Ziti CLI to 1.6.9, please? :)

```suggestion
  version = "1.6.9";

  src = fetchFromGitHub {
    owner = "openziti";
    repo = "ziti";
    tag = "v${finalAttrs.version}";
    hash = "sha256-Thk0h67qUL72xewbpjujv7mUYzpSAWJXMk6QmPFGqVg=";
  };

  vendorHash = "sha256-qHC9MqQ0SGTzt+WP+30UIe/lMk10DBYRjya5ZPiQblU=";
```
