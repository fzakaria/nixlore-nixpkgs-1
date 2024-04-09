From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ucc` build failure on x86_64-linux as of `0c165dec`
Date: Tue, 09 Apr 2024 16:06:15 +0000
Message-ID: <302699.c2045566482@nixpkgs.nixlore.dev>
In-Reply-To: <302699@nixpkgs.nixlore.dev>
References: <302699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302699#issuecomment-2045566482
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not reproduce the build failure on the current nixpkgs master (9733446b77f74f0d616d95e99872423322f97b0f).
```
nix-build -A ucc --arg config '{cudaSupport=true;  cudaCapabilities = ["8.0"];}'
```
Succeeds and produces: /nix/store/4hzqx98pgg160a3jn4mxwkndyvx4czix-ucc-1.2.0
