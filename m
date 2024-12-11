From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: init at 0-unstable-2024-12-10
Date: Wed, 11 Dec 2024 00:40:22 +0000
Message-ID: <363738.rc1879143873@nixpkgs.nixlore.dev>
In-Reply-To: <363738.patch.918e19b581cb@nixpkgs.nixlore.dev>
References: <363738@nixpkgs.nixlore.dev> <363738.patch.918e19b581cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363738#discussion_r1879143873
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  pkgs,
> +  lib,
> +  ...

```suggestion
  lib,
  buildGoModule,
  fetchFromGitHub
```
It's better to bring what you're using directly into scope instead of the top-level `pkgs`. This makes it much easier to override dependencies for example
