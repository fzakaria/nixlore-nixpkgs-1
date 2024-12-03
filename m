From: "Arsalan2356" <Arsalan2356@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: 6.11.5-zen1 -> v6.12.1-zen1; linuxKernel.kernels.linux_lqx: 6.11.5-lqx1 -> v6.12.1-lqx1
Date: Tue, 03 Dec 2024 02:04:25 +0000
Message-ID: <361041.c2513379202@nixpkgs.nixlore.dev>
In-Reply-To: <361041@nixpkgs.nixlore.dev>
References: <361041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361041#issuecomment-2513379202
X-GitHub-Login: Arsalan2356
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked through the results for the checks and it seems that there's a deprecated attribute being used which causes the failure, but I have no what I could do about that (doesn't seem to be caused by the kernel update to me). Any advice would be appreciated.
