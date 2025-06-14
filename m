From: "conroy-cheers" <conroy-cheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.vllm: 0.9.0.1 -> 0.9.1
Date: Sat, 14 Jun 2025 08:33:03 +0000
Message-ID: <416385.c2972479710@nixpkgs.nixlore.dev>
In-Reply-To: <416385@nixpkgs.nixlore.dev>
References: <416385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416385#issuecomment-2972479710
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was mistaken about being newly broken on CPU - it fails with some configuration options, but seems this was not changed since the last release. Seems to be working OK.

Also tested working on CUDA.
