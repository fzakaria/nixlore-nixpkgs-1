From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: init at v0.3.1 with rocm support
Date: Sat, 17 Feb 2024 16:56:52 +0000
Message-ID: <283842.c1950255708@nixpkgs.nixlore.dev>
In-Reply-To: <283842@nixpkgs.nixlore.dev>
References: <283842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283842#issuecomment-1950255708
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with CUDA, it works.
ROCm testing (on top of patches mentioned earlier, + couple of fixups on top of them) in progress.

Edit: retested with cuda, i was testing on base branch without https://github.com/NixOS/nixpkgs/pull/285249, I have patched dependencies for torch 2.2.0.
