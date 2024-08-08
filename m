From: "bonsairobo" <bonsairobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine won't work with Cuda
Date: Thu, 08 Aug 2024 06:47:54 +0000
Message-ID: <305891.c2275073866@nixpkgs.nixlore.dev>
In-Reply-To: <305891@nixpkgs.nixlore.dev>
References: <305891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-2275073866
X-GitHub-Login: bonsairobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, forcing the capture method to "KMS" (in the sunshine config) made it so I could at least stream, but it still falls back to CPU encoding instead of using CUDA, which is much slower.

I also tried the Sunshine flatpak (from Flathub), and it works flawlessly with nvenc + CUDA. So it does seem like there's a bug with this nix module.
