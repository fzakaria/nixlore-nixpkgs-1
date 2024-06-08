From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadolint-sarif: init at 0.4.2
Date: Sat, 08 Jun 2024 14:51:51 +0000
Message-ID: <266577.rc1632056273@nixpkgs.nixlore.dev>
In-Reply-To: <266577.patch.9cb732179e23@nixpkgs.nixlore.dev>
References: <266577@nixpkgs.nixlore.dev> <266577.patch.9cb732179e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266577#discussion_r1632056273
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hadolint-sarif/package.nix b/pkgs/by-name/ha/hadolint-sarif/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "${pname}-v${version}";
> +    hash = "sha256-EzWzDeIeSJ11CVcVyAhMjYQJcKHnieRrFkULc5eXAno=";
> +  };
> +
> +  cargoHash = "sha256-AMRL1XANyze8bJe3fdgZvBnl/NyuWP13jixixqiPmiw=";
> +  cargoBuildFlags = [
> +    "--package"
> +    pname

```suggestion
    "hadolint-sarif"
```
