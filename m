From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/0]_linuxPackages.it87:_unstable-2024-06-09_?= =?utf-8?q?=E2=86=92_unstable-2025-27-03?=
Date: Fri, 08 Aug 2025 22:51:36 +0000
Message-ID: <399927.rc2264098569@nixpkgs.nixlore.dev>
In-Reply-To: <399927@nixpkgs.nixlore.dev>
References: <399927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399927#discussion_r2264098569
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/it87/default.nix b/pkgs/os-specific/linux/it87/default.nix
> @@ -7,15 +7,15 @@
>  
>  stdenv.mkDerivation rec {
>    name = "it87-${version}-${kernel.version}";
> -  version = "unstable-2024-06-09";
> +  version = "unstable-2025-03-27";

```suggestion
  version = "0-unstable-2025-03-27";
```
It must start with a digit
