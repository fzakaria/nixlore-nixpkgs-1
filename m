From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: 22.12 -> 24.07
Date: Sun, 18 Aug 2024 16:07:12 +0000
Message-ID: <330897.rc1721010112@nixpkgs.nixlore.dev>
In-Reply-To: <330897.patch.4f5ccc4fe7d5@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev> <330897.patch.4f5ccc4fe7d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897#discussion_r1721010112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndn-tools/package.nix b/pkgs/by-name/nd/ndn-tools/package.nix
> @@ -1,39 +1,37 @@
> [...]
> -, openssl
> -, pkg-config
> -, sphinx
> -, wafHook
> +{
> +  lib,
> +  stdenv,
> +  boost ? ndn-cxx.boost,

```suggestion
```
