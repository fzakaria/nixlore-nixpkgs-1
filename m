From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.11.0 -> 2.12.3
Date: Fri, 12 Apr 2024 09:35:27 +0000
Message-ID: <302907.c2051402612@nixpkgs.nixlore.dev>
In-Reply-To: <302907@nixpkgs.nixlore.dev>
References: <302907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302907#issuecomment-2051402612
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've built the cuda version and made it work with success ! 

I get this warning when building the tests.
```
$ nix-build -A local-ai.tests                           
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
```
