From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minidlna: add Arch patch for FFmpeg 7
Date: Sun, 13 Oct 2024 23:23:22 +0000
Message-ID: <348374.c2409317532@nixpkgs.nixlore.dev>
In-Reply-To: <348374@nixpkgs.nixlore.dev>
References: <348374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348374#issuecomment-2409317532
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arch has a patch for FFmpeg 7 support: https://gitlab.archlinux.org/archlinux/packaging/packages/minidlna/-/raw/affcf0dd1e6f8e33d0ba90b2b0733736fa1aeb71/ffmpeg7.patch. Could you `fetchpatch2` it instead?
