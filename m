From: "nyanmisaka" <nyanmisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Tue, 03 Dec 2024 06:25:34 +0000
Message-ID: <354936.c2513665538@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2513665538
X-GitHub-Login: nyanmisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/303074#issuecomment-2339999636

> To be compatible with both old and new GPUs, just make sure both runtimes are installed at the same time, which will not break anything.

Support for legacy and new GPUs has been **split into two** packages.

`intel-media-sdk`: ONLY support <= 11th gen

`intel-vpl-rt`: ONLY support >= 11th gen
