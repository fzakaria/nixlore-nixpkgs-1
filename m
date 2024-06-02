From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellcheck-sarif: init at 0.4.2
Date: Sun, 02 Jun 2024 17:40:48 +0000
Message-ID: <266575.rc1623609832@nixpkgs.nixlore.dev>
In-Reply-To: <266575.patch.e26bfee964c3@nixpkgs.nixlore.dev>
References: <266575@nixpkgs.nixlore.dev> <266575.patch.e26bfee964c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266575#discussion_r1623609832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shellcheck-sarif/package.nix b/pkgs/by-name/sh/shellcheck-sarif/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "${pname}-v${version}";
> +    hash = "sha256-EzWzDeIeSJ11CVcVyAhMjYQJcKHnieRrFkULc5eXAno=";
> +  };
> +
> +  cargoHash = "sha256-JuE/Z0qrS/3BRlb0jTGDfV0TYk74Q75X1wv/IERxqeQ=";
> +  cargoBuildFlags = [
> +    "--package"
> +    pname

pname shouldn't be substituted here
