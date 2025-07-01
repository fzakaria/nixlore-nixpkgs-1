From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Tue, 01 Jul 2025 16:56:16 +0000
Message-ID: <406675.c3024828886@nixpkgs.nixlore.dev>
In-Reply-To: <406675@nixpkgs.nixlore.dev>
References: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-3024828886
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rereading some of the triton code I think maybe including `"8.6"` is a possible solution here: https://github.com/triton-lang/triton/blob/v3.3.1/third_party/nvidia/backend/compiler.py#L51-L104

Going to try another build with that and see if it works.
