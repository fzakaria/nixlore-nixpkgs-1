From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tidy-sarif: init at 0.4.2
Date: Sat, 08 Jun 2024 14:52:52 +0000
Message-ID: <266572.rc1632056371@nixpkgs.nixlore.dev>
In-Reply-To: <266572.patch.fbb2d4dea97d@nixpkgs.nixlore.dev>
References: <266572@nixpkgs.nixlore.dev> <266572.patch.fbb2d4dea97d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266572#discussion_r1632056371
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clang-tidy-sarif/package.nix b/pkgs/by-name/cl/clang-tidy-sarif/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "${pname}-v${version}";
> +    hash = "sha256-EzWzDeIeSJ11CVcVyAhMjYQJcKHnieRrFkULc5eXAno=";
> +  };
> +
> +  cargoHash = "sha256-NzdgfHRDgLB6sMhBflk9rACEocLP23KlZL22iAfBfh8=";
> +  cargoBuildFlags = [
> +    "--package"
> +    pname

```suggestion
    "clang-tidy-sarif"
```
