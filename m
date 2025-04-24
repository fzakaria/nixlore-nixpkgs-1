From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Thu, 24 Apr 2025 21:02:05 +0000
Message-ID: <401501.rc2059227219@nixpkgs.nixlore.dev>
In-Reply-To: <401501.patch.075158371ad6@nixpkgs.nixlore.dev>
References: <401501@nixpkgs.nixlore.dev> <401501.patch.075158371ad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401501#discussion_r2059227219
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
> @@ -33,55 +33,44 @@
>    xz,
>    zlib,
>    zstd,
> -  _7zz,
> +  p7zip,
> +  makeWrapper,

Can you use makeBinaryWrapper instead?
