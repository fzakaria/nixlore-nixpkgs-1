From: "conroy-cheers" <conroy-cheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.vllm: 0.9.0.1 -> 0.9.1
Date: Fri, 13 Jun 2025 08:51:22 +0000
Message-ID: <416385.c2969591374@nixpkgs.nixlore.dev>
In-Reply-To: <416385@nixpkgs.nixlore.dev>
References: <416385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416385#issuecomment-2969591374
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be broken on CPU as doesn't appear to properly handle the optional `intel_extension_for_pytorch` anymore, when it did in 0.9.0.1.

Still need to test with CUDA.
