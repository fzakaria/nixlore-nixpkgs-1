From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shh: init at 2023.12.16
Date: Wed, 17 Apr 2024 13:49:09 +0000
Message-ID: <289715.rc1568880156@nixpkgs.nixlore.dev>
In-Reply-To: <289715.patch.f17770edb689@nixpkgs.nixlore.dev>
References: <289715@nixpkgs.nixlore.dev> <289715.patch.f17770edb689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289715#discussion_r1568880156
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shh/package.nix b/pkgs/by-name/sh/shh/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +, python3
> +, strace
> +, systemd
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "shh";
> +  version = "2023.12.16";

Latest release is now [v2024.4.5](https://github.com/desbma/shh/releases/tag/v2024.4.5)

```suggestion
  version = "2024.4.5";
```
