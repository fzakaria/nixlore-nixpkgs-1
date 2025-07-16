From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: use finalAttrs pattern and versionCheckHook
Date: Wed, 16 Jul 2025 01:39:39 +0000
Message-ID: <423259.rc2209026368@nixpkgs.nixlore.dev>
In-Reply-To: <423259.patch.b87fa77b80b4@nixpkgs.nixlore.dev>
References: <423259@nixpkgs.nixlore.dev> <423259.patch.b87fa77b80b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423259#discussion_r2209026368
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxedo-rs/package.nix b/pkgs/by-name/tu/tuxedo-rs/package.nix
> @@ -2,10 +2,9 @@
>    lib,
>    fetchFromGitHub,
>    rustPlatform,
> -  testers,
> -  tuxedo-rs,
> +  versionCheckHook

```suggestion
  versionCheckHook,
```
