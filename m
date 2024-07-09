From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cupy: 13.0->13.2, patch to find libcudart-static
Date: Tue, 09 Jul 2024 19:44:05 +0000
Message-ID: <324672.c2218525393@nixpkgs.nixlore.dev>
In-Reply-To: <324672@nixpkgs.nixlore.dev>
References: <324672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324672#issuecomment-2218525393
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds now (if I bring in my cutensor fixes from https://github.com/NixOS/nixpkgs/pull/324674). `nixpkgs-review` will still fail to build cupy and possibly revdeps like chainer, if you're sceptical of this PR, it might make sense to merge the cutensor fix first.
