From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: Fix build
Date: Wed, 19 Feb 2025 10:16:55 +0000
Message-ID: <377696.c2668179535@nixpkgs.nixlore.dev>
In-Reply-To: <377696@nixpkgs.nixlore.dev>
References: <377696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377696#issuecomment-2668179535
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if `--enable-all` is really worth it.

Not for NixOS itself when it wants to use Limine as bootloader for itself. But it is important for OS developers that want to create bootable images for various systems for their custom kernels/custom OS.


Thanks for putting time and effort into this!
