From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama-cuda: works with only subset of GPU CUDA architectures supported by ollama, not documented anywhere
Date: Wed, 24 Dec 2025 09:03:29 +0000
Message-ID: <421775.c3689170776@nixpkgs.nixlore.dev>
In-Reply-To: <421775@nixpkgs.nixlore.dev>
References: <421775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421775#issuecomment-3689170776
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> re: workaround - seems like you'd be better off setting `cudaArches`

I can confirm this fixes the OP error message, at least when using the value from `nvidia-smi --query-gpu=compute_cap --format=csv |tr -d .`.

Now my llama3.2:1b runs on 100% CPU, though. 🙈
