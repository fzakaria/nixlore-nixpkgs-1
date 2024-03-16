From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] svt-av1: 1.8.0 -> 2.0.0
Date: Sat, 16 Mar 2024 22:16:03 +0000
Message-ID: <293340.c2002156862@nixpkgs.nixlore.dev>
In-Reply-To: <293340@nixpkgs.nixlore.dev>
References: <293340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293340#issuecomment-2002156862
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to staging-next for testing, built `ffmpeg` (4, 5 & 6) with svt-av1 enabled on macos 12 x86_64 & nixos x86_64 (also for `pkgsi686Linux`). Built `pkgsLLVM`, `pkgsStatic`, `pkgsCross.aarch64-multiplatform` variants. Built on aarch64-linux.
