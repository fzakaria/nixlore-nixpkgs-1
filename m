From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaci: init at 0-unstable-2024-12-10
Date: Fri, 31 Jan 2025 11:44:18 +0000
Message-ID: <276142.rc1937100258@nixpkgs.nixlore.dev>
In-Reply-To: <276142.patch.1431978735c1@nixpkgs.nixlore.dev>
References: <276142@nixpkgs.nixlore.dev> <276142.patch.1431978735c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276142#discussion_r1937100258
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flaci/package.nix b/pkgs/by-name/fl/flaci/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    owner = "gitmh";
> +    repo = "FLACI";
> +    rev = "cc03bb2b4c8cf205d04936cc2110acd34397b789";
> +    hash = "sha256-Wgkxlz4d1KNoPL9290D1qIbOqUYW/iAIWE9YL35Tfno=";
> +  };
> +
> +  # Make dependency install not fail because the electron install wants to download a binary
> +  ELECTRON_SKIP_BINARY_DOWNLOAD = 1;

```suggestion
  env = {
    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
  };

```
Nit to match other packages
