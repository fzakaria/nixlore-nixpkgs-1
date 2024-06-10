From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librarian-puppet-go: remove
Date: Mon, 10 Jun 2024 13:43:22 +0000
Message-ID: <318787.rc1633277879@nixpkgs.nixlore.dev>
In-Reply-To: <318787@nixpkgs.nixlore.dev>
References: <318787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318787#discussion_r1633277879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librarian-puppet-go/package.nix b/pkgs/by-name/li/librarian-puppet-go/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-IEhqyowyLTXDEhg4nkix1N45S0+k+RngMP6TsaZQ4mI=";
> +  };
> +
> +  vendorHash = "sha256-kz2cEBRi6iVtoqPAEPXvfITV+DNwZTm/1ni5Zb6rthQ=";
> +
> +  patches = [
> +    # Migrate the project to Go modules.

```suggestion
    # Migrate the project to Go modules.
    # https://github.com/tmtk75/librarian-puppet-go/pull/6
```
