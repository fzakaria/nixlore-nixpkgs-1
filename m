From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aprx: init at 2.9.1-unstable-2021-09-21
Date: Fri, 08 Mar 2024 19:07:39 +0000
Message-ID: <293890.rc1518182413@nixpkgs.nixlore.dev>
In-Reply-To: <293890.patch.d2ccd0b5be5e@nixpkgs.nixlore.dev>
References: <293890@nixpkgs.nixlore.dev> <293890.patch.d2ccd0b5be5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293890#discussion_r1518182413
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aprx/package.nix b/pkgs/by-name/ap/aprx/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +, fetchFromGitHub
> +, installShellFiles
> +, perl
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "aprx-unstable";
> +  version = "2021-09-21";

```suggestion
  version = "2.9.1-unstable-2021-09-21";
```
