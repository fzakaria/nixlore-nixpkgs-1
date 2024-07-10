From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: relax deps, add cuda stdenv
Date: Wed, 10 Jul 2024 19:37:01 +0000
Message-ID: <326145.c2221281481@nixpkgs.nixlore.dev>
In-Reply-To: <326145@nixpkgs.nixlore.dev>
References: <326145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326145#issuecomment-2221281481
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm I haven't encountered the infinite recursion, it builds successfully for me. How did you trigger it? 
I didn't author the `broken` line, but I would assume yes it wants you to have either cuda or rocm (can confirm it reports itself as broken if I don't enable `cudaSupport`).

EDIT: Oh, I see it in the ofborg output. Can fix.
