From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] koji: 2.2.0 -> 3.2.0
Date: Thu, 03 Apr 2025 14:11:03 +0000
Message-ID: <395704.rc2027089017@nixpkgs.nixlore.dev>
In-Reply-To: <395704.patch.798b0863a6a6@nixpkgs.nixlore.dev>
References: <395704@nixpkgs.nixlore.dev> <395704.patch.798b0863a6a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395704#discussion_r2027089017
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koji/package.nix b/pkgs/by-name/ko/koji/package.nix
> @@ -1,45 +1,74 @@
> [...]
> +  stdenv,
>    rustPlatform,
>    fetchFromGitHub,
>    pkg-config,
>    perl,
>    udev,
>    openssl,
> +  git,

```suggestion
  gitMinimal,
```
