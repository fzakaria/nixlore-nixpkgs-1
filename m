From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.15.0 -> 2.16.0
Date: Sat, 15 Jun 2024 20:15:52 +0000
Message-ID: <319885.c2170631443@nixpkgs.nixlore.dev>
In-Reply-To: <319885@nixpkgs.nixlore.dev>
References: <319885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319885#issuecomment-2170631443
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested it and it works, it even fixes some build option I had to disable.
I still have the `ggml_cuda_init: failed to initialize CUDA: CUDA driver is a stub library` issue but this might rbe related more to llama.cpp version or sthg else. Anyway thanks and merging.
