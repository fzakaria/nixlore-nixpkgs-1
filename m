From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy-sarif: init at 0.4.2
Date: Sun, 02 Jun 2024 17:40:30 +0000
Message-ID: <266558.rc1623608757@nixpkgs.nixlore.dev>
In-Reply-To: <266558.patch.16f704595dec@nixpkgs.nixlore.dev>
References: <266558@nixpkgs.nixlore.dev> <266558.patch.16f704595dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266558#discussion_r1623608757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clippy-sarif/package.nix b/pkgs/by-name/cl/clippy-sarif/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = "${pname}-v${version}";
> +    hash = "sha256-EzWzDeIeSJ11CVcVyAhMjYQJcKHnieRrFkULc5eXAno=";
> +  };
> +
> +  cargoHash = "sha256-F3NrqkqLdvMRIuozCMMqwlrrf5QrnmcEhy4TGSzPhiU=";
> +  cargoBuildFlags = [
> +    "--package"
> +    pname

```suggestion
    "clippy-sarif"
```
substituting pname wherever possible is an anti pattern
