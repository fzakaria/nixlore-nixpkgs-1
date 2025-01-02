From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syspower: 0-unstable-2024-12-10 -> 0-unstable-2025-01-02
Date: Thu, 02 Jan 2025 20:40:44 +0000
Message-ID: <370325.rc1901244119@nixpkgs.nixlore.dev>
In-Reply-To: <370325.patch.ffd89cf01fd7@nixpkgs.nixlore.dev>
References: <370325@nixpkgs.nixlore.dev> <370325.patch.ffd89cf01fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370325#discussion_r1901244119
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syspower/package.nix b/pkgs/by-name/sy/syspower/package.nix
> @@ -9,13 +9,13 @@
>  }:
>  stdenv.mkDerivation {
>    pname = "syspower";
> -  version = "0-unstable-2024-12-10";
> +  version = "0-unstable-2025-1-2";

```suggestion
  version = "0-unstable-2025-01-02";
```
