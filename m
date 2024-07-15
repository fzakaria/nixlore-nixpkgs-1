From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cc-wrapper: add support for `shadowstack` hardening flag
Date: Mon, 15 Jul 2024 19:27:14 +0000
Message-ID: <326819.c2229228093@nixpkgs.nixlore.dev>
In-Reply-To: <326819@nixpkgs.nixlore.dev>
References: <326819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326819#issuecomment-2229228093
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah - this sounds like it might be resolved with glibc's `enableCET` `permissive` mode. Perhaps I shouldn't force it to strict mode. 

Out of interest, does it give you the *same* error with/without `shadowstack` enabled for llvm?
