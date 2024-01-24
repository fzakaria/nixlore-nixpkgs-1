From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ollama: 0.1.17 -> 0.1.21
Date: Wed, 24 Jan 2024 16:47:51 +0000
Message-ID: <283496.c1908522758@nixpkgs.nixlore.dev>
In-Reply-To: <283496@nixpkgs.nixlore.dev>
References: <283496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283496#issuecomment-1908522758
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update, gonna raise my hands here. I also tried no to use `llama-cpp` from nixpkgs and let `ollama`'s script to build their version of `llama-cpp`. 

Some checks are broken in that case (https://github.com/ollama/ollama/blob/f63dc2db5c00de0f6b0b5ea9b53bb20e83513cea/llm/generate/gen_linux.sh#L134). It seems this is a pretty deep rabbit hole.
