From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: relax deps, add cuda stdenv
Date: Wed, 10 Jul 2024 21:28:17 +0000
Message-ID: <326145.c2221527873@nixpkgs.nixlore.dev>
In-Reply-To: <326145@nixpkgs.nixlore.dev>
References: <326145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326145#issuecomment-2221527873
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Huh, did you manage to get it to work without updating triton?
https://github.com/NixOS/nixpkgs/pull/292996~~

Ah, sorry, didn't recognize this is update of an old version, new version (>0.3.3) requires updated yet not released on github triton, and it is a PITA.

> at least one back-end has to be enabled

Version 0.3.3 doesn't build on CPU.
