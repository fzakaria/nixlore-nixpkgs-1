From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedv: 1.9.9.2 -> 2.0
Date: Sat, 28 Jun 2025 14:53:07 +0000
Message-ID: <415393.rc2173313305@nixpkgs.nixlore.dev>
In-Reply-To: <415393.patch.3587eb72e474@nixpkgs.nixlore.dev>
References: <415393@nixpkgs.nixlore.dev> <415393.patch.3587eb72e474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415393#discussion_r2173313305
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
> @@ -4,6 +4,8 @@
>    stdenv,
>    fetchFromGitHub,
>    cmake,

```suggestion
  cmake,
  pkg-config,
```
