From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.13.2 -> 2.13.3
Date: Sun, 28 Jul 2024 13:49:11 +0000
Message-ID: <329736.c2254525879@nixpkgs.nixlore.dev>
In-Reply-To: <329736@nixpkgs.nixlore.dev>
References: <329736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329736#issuecomment-2254525879
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again cherry-picked to staging-next, built `libxmlxx`, `libxslt`, `glib`, `python3.pkgs.lxml`, `perlPackages.XMLLibXML`, `xmlsec` on nixos x86_64. Built `pkgsStatic.libxmlxx` & `pkgsStatic.libxslt`. Built `pkgsMusl.libxml2`, `pkgsCross.aarch64-multiplatform.libxml2`, `pkgsi686Linux.libxml2`.
