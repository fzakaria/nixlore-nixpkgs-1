From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.12.3 -> 2.12.3-unstable-2023-12-14
Date: Sat, 30 Dec 2023 00:51:08 +0000
Message-ID: <277555.c1872410213@nixpkgs.nixlore.dev>
In-Reply-To: <277555@nixpkgs.nixlore.dev>
References: <277555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277555#issuecomment-1872410213
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to staging-next for testing, built `pkgsStatic`, `pkgsMusl`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants on nixos x86_64. Built `libxslt` `libsoup`, `librdf`, `gvfs`, `glib`, `librsvg`, `gtk3`, `exiv2`, `libarchive`, `libxmlxx`, `librest`, `python3.pkgs.lxml`, `perlPackages.XMLLibXML` on x86_64 nixos. Built `libxslt`, `libsoup`, `librdf`, `python3.pkgs.lxml`,  `perlPackages.XMLLibXML` on macos 12 x86_64 (and of course the bootstrap loop because it includes `libxml2`)
