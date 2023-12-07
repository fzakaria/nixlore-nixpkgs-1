From: "blurgyy" <blurgyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp
Date: Thu, 07 Dec 2023 02:47:44 +0000
Message-ID: <272569.c1844127442@nixpkgs.nixlore.dev>
In-Reply-To: <272569@nixpkgs.nixlore.dev>
References: <272569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272569#issuecomment-1844127442
X-GitHub-Login: blurgyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it needs `openblasSupport = false` for llama-cpp to build with cuda/rocm support.  Related: https://github.com/NixOS/nixpkgs/pull/257760#issuecomment-1794967371
