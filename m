From: "Martin1887" <Martin1887@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RD image overlaps OS image
Date: Sun, 07 Apr 2024 16:04:34 +0000
Message-ID: <295660.c2041515643@nixpkgs.nixlore.dev>
In-Reply-To: <295660@nixpkgs.nixlore.dev>
References: <295660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295660#issuecomment-2041515643
X-GitHub-Login: Martin1887
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the correction. I couldn't fix it anyway.

The single solution for me was not modifying the kernel package with parameters, nor using another kernel package (from unstable, nixos-hardware, etc.).

Note however than updates over the default kernel package work well.
