From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jax: add missing cuda libraries
Date: Sun, 02 Feb 2025 03:07:52 +0000
Message-ID: <375186.c2629220353@nixpkgs.nixlore.dev>
In-Reply-To: <375186@nixpkgs.nixlore.dev>
References: <375186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375186#issuecomment-2629220353
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @stephen-huan , thanks for putting this together. IIRC we set up a test suite of CUDA-enabled tests for jax/jaxlib a while back. I'm curious why those tests didn't flag these things earlier? In any case, we should fill those gaps in the test suite while we're at it.
