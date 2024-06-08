From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexxy: init at 0-unstable-2024-02-24
Date: Sat, 08 Jun 2024 09:32:33 +0000
Message-ID: <318012.rc1631998397@nixpkgs.nixlore.dev>
In-Reply-To: <318012.patch.682708ace946@nixpkgs.nixlore.dev>
References: <318012@nixpkgs.nixlore.dev> <318012.patch.682708ace946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318012#discussion_r1631998397
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexxy/package.nix b/pkgs/by-name/he/hexxy/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  unstableGitUpdater,
> +}:
> +buildGoModule {
> +  pname = "hexxy";
> +  version = "0-unstable-2024-06-07";

```suggestion
  version = "0-unstable-2024-02-24";
```
