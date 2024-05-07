From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.dtc: fix build
Date: Tue, 07 May 2024 20:11:15 +0000
Message-ID: <309929.rc1593012870@nixpkgs.nixlore.dev>
In-Reply-To: <309929.patch.13efe012c484@nixpkgs.nixlore.dev>
References: <309929@nixpkgs.nixlore.dev> <309929.patch.13efe012c484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309929#discussion_r1593012870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/fixstatic.patch b/pkgs/development/compilers/dtc/fixstatic.patch
> @@ -0,0 +1,30 @@
> +diff -ur dtc-before/libfdt/meson.build dtc-after/libfdt/meson.build

Can we upstream parts of this?
