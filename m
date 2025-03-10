From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.libsysinfo: init
Date: Mon, 10 Mar 2025 08:14:11 +0000
Message-ID: <387377.c2709748917@nixpkgs.nixlore.dev>
In-Reply-To: <387377@nixpkgs.nixlore.dev>
References: <387377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387377#issuecomment-2709748917
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs/os-specific/bsd/freebsd/pkgs functions like pkgs/by-name - this can be built as `freebsd.libsysinfo`, though you probably want `pkgsCross.x86_64-freebsd.freebsd.libsysinfo`.

I've added the requested information.
