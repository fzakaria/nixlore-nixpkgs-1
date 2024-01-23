From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3packages.openai-triton-no-cuda not importable
Date: Tue, 23 Jan 2024 15:53:25 +0000
Message-ID: <283235.c1906363922@nixpkgs.nixlore.dev>
In-Reply-To: <283235@nixpkgs.nixlore.dev>
References: <283235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283235#issuecomment-1906363922
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your quick reply, @SomeoneSerge, highly appreciated :)

I am ready to put work into this. What would you recommend to solve this issue going forward? It would be great if you could provide some pointers to issues/merge requests (maybe also upstream) with past attempts at this.

Also some advice on how to practically develop a patch for triton & nixpkgs practically would be highly appreciated. My approach would be to fork both triton and nixpkgs, push changes to my triton fork, adapt the reference in nixpkgs locally, calculate the sha256sum and then build with `nix-build -A python3Packages.openai-triton`. This is a rather tedious process. Is there a simpler way? Many thanks!
