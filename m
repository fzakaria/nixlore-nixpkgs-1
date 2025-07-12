From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Sat, 12 Jul 2025 01:39:10 +0000
Message-ID: <406675.c3064482858@nixpkgs.nixlore.dev>
In-Reply-To: <406675@nixpkgs.nixlore.dev>
References: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-3064482858
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any news on this? its preventing me from running `vllm` on nixos (ive been using it in a container for the longest time, but it would be awesome to have it in nixpkgs).
> thanks!

The branch I made has the required changes and works. Just requires building locally. 

I am hoping to put a PR in the next few days.
