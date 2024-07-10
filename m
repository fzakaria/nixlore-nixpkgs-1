From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cutensor: 1.7.0 -> 2.0.2.4
Date: Wed, 10 Jul 2024 21:00:36 +0000
Message-ID: <324674.c2221457118@nixpkgs.nixlore.dev>
In-Reply-To: <324674@nixpkgs.nixlore.dev>
References: <324674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324674#issuecomment-2221457118
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, ok, so I think we need to disable this for cuda < 11, the other builds are to be expected, cupy is a dep but broken anyway, cupy being broken means vllm and chainer can't build. So the only unexpected fails are for the old cuda.
