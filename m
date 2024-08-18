From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: 22.12 -> 24.07
Date: Sun, 18 Aug 2024 16:07:19 +0000
Message-ID: <330897.rc1721010125@nixpkgs.nixlore.dev>
In-Reply-To: <330897.patch.18258fbd151f@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev> <330897.patch.18258fbd151f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897#discussion_r1721010125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nfd/package.nix b/pkgs/by-name/nf/nfd/package.nix
> @@ -0,0 +1,53 @@
> +{
> +  lib,
> +  stdenv,
> +  boost ? ndn-cxx.boost,

```suggestion
```
