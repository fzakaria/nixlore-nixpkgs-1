From: "conroy-cheers" <conroy-cheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.vllm: 0.8.3 -> 0.9.0.1
Date: Mon, 09 Jun 2025 03:51:30 +0000
Message-ID: <414949.c2954558637@nixpkgs.nixlore.dev>
In-Reply-To: <414949@nixpkgs.nixlore.dev>
References: <414949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414949#issuecomment-2954558637
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved `flashinfer` to the CUDA-only dependencies and added a patch to drop the unpackaged Intel requirements, as they are optional. Tested working on CPU - wow, it builds fast without all the CUDA kernels!
