From: "ZacxDev" <ZacxDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Wed, 18 Jun 2025 19:48:08 +0000
Message-ID: <406675.c2985506551@nixpkgs.nixlore.dev>
In-Reply-To: <406675@nixpkgs.nixlore.dev>
References: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-2985506551
X-GitHub-Login: ZacxDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with a 5080, I'm trying to build the latest python312Packages.vllm but it eats my entire 64gb of ram 10 minutes into to build and then freezes my entire machine.

If there is some way to manually get a cached version someone can share I would appreciate that greatly so I can continue to debug; I am stuck not being able to run vllm (or sglang) because of this.
