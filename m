From: "nikololiahim" <nikololiahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multiple packages: crash on aarch64-linux
Date: Thu, 17 Apr 2025 06:22:05 +0000
Message-ID: <399133.c2811890477@nixpkgs.nixlore.dev>
In-Reply-To: <399133@nixpkgs.nixlore.dev>
References: <399133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399133#issuecomment-2811890477
X-GitHub-Login: nikololiahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually have no clue of what might be causing this... My guess would one of the following:

1. Somehow the binaries for the wrong architecture get pulled in from cache.nixos.org
2. The architecture of raspberry pi isn't aarch64-linux
3. glibc pulled in from the latest unstable is compatible with 6.6.51 kernel
