From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerca: init at 0-unstable-2025-05-10
Date: Fri, 16 May 2025 09:16:48 +0000
Message-ID: <405743.rc2092675280@nixpkgs.nixlore.dev>
In-Reply-To: <405743.patch.c0f2d8c5514a@nixpkgs.nixlore.dev>
References: <405743@nixpkgs.nixlore.dev> <405743.patch.c0f2d8c5514a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405743#discussion_r2092675280
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cerca/package.nix b/pkgs/by-name/ce/cerca/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {
> +  pname = "cerca";
> +  version = "unstable-2025-05-06";

```suggestion
  version = "0-unstable-2025-05-06";
```

Also commit message
