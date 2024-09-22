From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 22 Sep 2024 18:18:30 +0000
Message-ID: <308097.c2366901977@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2366901977
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question.. what exactly did you do with your setup? Did you happen to enable nix-ld and put any environment options and/or enable the `cudaSupport` option? `nvidia-smi` tells me I have the Driver Version 560.35.03 and CUDA Version 12.6. Maybe my [flake](insight) could offer some insight as to why it could be acting up on my end.

Yes, I do have cudaSupport enabled. I’m on NVidia 560.35.03, apparently on CUDA 12.4. Kernel 6.10.10.

I’ll run an update to see if I get that CUDA 12.6 (and the newest kernel) and see if it continues working or if it gets the same problems as you’re having.
