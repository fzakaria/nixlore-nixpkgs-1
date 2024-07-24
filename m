From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changeme: init at 1.2.3
Date: Wed, 24 Jul 2024 15:38:20 +0000
Message-ID: <325188.rc1690036965@nixpkgs.nixlore.dev>
In-Reply-To: <325188.patch.e04f1a7f3d60@nixpkgs.nixlore.dev>
References: <325188@nixpkgs.nixlore.dev> <325188.patch.e04f1a7f3d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325188#discussion_r1690036965
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/changeme/package.nix b/pkgs/by-name/ch/changeme/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  makeWrapper,
> +  installShellFiles,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "changeme";
> +  version = "1.2.3";
> +  format = "other";

```suggestion
  pyproject = false;
```
