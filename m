From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sideswap: init at 1.8.0
Date: Mon, 09 Jun 2025 19:39:53 +0000
Message-ID: <415100.rc2136367794@nixpkgs.nixlore.dev>
In-Reply-To: <415100.rc2136312370@nixpkgs.nixlore.dev>
References: <415100@nixpkgs.nixlore.dev> <415100.rc2136312370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415100#discussion_r2136367794
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/do-not-read-os-release.patch b/pkgs/development/compilers/flutter/patches/do-not-read-os-release.patch

If the file is removed, it will fail with that error. I'll remove the commit here once https://github.com/NixOS/nixpkgs/pull/415392 is in.
