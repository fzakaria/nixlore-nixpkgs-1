From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidndkPkgs: Fix unsupported hardening flags & rename `androidndkPkgs_23b`
Date: Mon, 22 Jul 2024 01:24:30 +0000
Message-ID: <328791.c2241875973@nixpkgs.nixlore.dev>
In-Reply-To: <328791@nixpkgs.nixlore.dev>
References: <328791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328791#issuecomment-2241875973
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsCross.armv7a-android-prebuilt.hello

@RossComputerGuy android ndk doesn't support aarch64-linux https://developer.android.com/ndk/downloads
