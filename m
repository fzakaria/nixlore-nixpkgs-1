From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpuinfo: init at 0-unstable-2024-06-02
Date: Wed, 10 Jul 2024 12:25:07 +0000
Message-ID: <323890.rc1672171252@nixpkgs.nixlore.dev>
In-Reply-To: <323890.patch.5e414b8800f4@nixpkgs.nixlore.dev>
References: <323890@nixpkgs.nixlore.dev> <323890.patch.5e414b8800f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323890#discussion_r1672171252
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpuinfo/package.nix b/pkgs/by-name/cp/cpuinfo/package.nix
> @@ -0,0 +1,52 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  cmake,
> +  pkg-config,
> +  stdenv,
> +  gtest,
> +  gbenchmark,

```suggestion
```
