From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vllm: 0.6.2 -> 0.6.4
Date: Fri, 29 Nov 2024 16:28:40 +0000
Message-ID: <359609.c2508116206@nixpkgs.nixlore.dev>
In-Reply-To: <359609@nixpkgs.nixlore.dev>
References: <359609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359609#issuecomment-2508116206
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I will need to mark this as draft as I am struggling to get this working under CUDA. The CPU backend works but CUDA is sadly not so straightforward; somehow a non-CUDA-enabled `torch` is sneaking into the dependency closure, even when setting `cudaSupport` globally.
