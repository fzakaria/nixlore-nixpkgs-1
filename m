From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: build the grpc gem with gcc13
Date: Tue, 24 Dec 2024 02:55:51 +0000
Message-ID: <367707.c2560570895@nixpkgs.nixlore.dev>
In-Reply-To: <367707@nixpkgs.nixlore.dev>
References: <367707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367707#issuecomment-2560570895
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is a bit hacky; feel free to improve. Broken by switching the default stdenv to gcc14.
> 
> ok -- got it to build with gcc-14. fix ruby-modules not to clobber `NIX_CFLAGS_COMPILE` and add a patch to fix the build.
> 
> `nixosTests.gitlab` still timing out tho.

- PR with gcc-14 fixes: https://github.com/NixOS/nixpkgs/pull/367783
