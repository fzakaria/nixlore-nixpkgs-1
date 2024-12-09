From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] primitive: init at 0-unstable-2020-05-04
Date: Mon, 09 Dec 2024 01:33:06 +0000
Message-ID: <363381.rc1875147919@nixpkgs.nixlore.dev>
In-Reply-To: <363381.patch.e5caf0f86228@nixpkgs.nixlore.dev>
References: <363381@nixpkgs.nixlore.dev> <363381.patch.e5caf0f86228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363381#discussion_r1875147919
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/primitive/package.nix b/pkgs/by-name/pr/primitive/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  fetchpatch,
> +}:
> +
> +buildGoModule {
> +  pname = "primitive";
> +  version = "unstable-2020-05-04";

```suggestion
  version = "0-unstable-2020-05-04";
```
see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
