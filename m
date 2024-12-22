From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conjure-tor: init at 0-unstable-2024-11-11
Date: Sun, 22 Dec 2024 18:00:50 +0000
Message-ID: <367417.rc1895010885@nixpkgs.nixlore.dev>
In-Reply-To: <367417.patch.fdc1faed2944@nixpkgs.nixlore.dev>
References: <367417@nixpkgs.nixlore.dev> <367417.patch.fdc1faed2944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367417#discussion_r1895010885
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conjure-tor/package.nix b/pkgs/by-name/co/conjure-tor/package.nix
> @@ -0,0 +1,26 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitLab,
> +}:
> +buildGoModule {
> +  name = "conjure-tor";
> +  version = "0-unstable-2024-12-22";

```suggestion
  pname = "conjure-tor";
  version = "0-unstable-2024-11-11";
```

The date in unstable releases should be the date of commit, not today
