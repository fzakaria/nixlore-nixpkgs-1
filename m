From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add stdenv & CC support for Zig
Date: Sat, 29 Jun 2024 04:21:13 +0000
Message-ID: <318034.c2197893281@nixpkgs.nixlore.dev>
In-Reply-To: <318034@nixpkgs.nixlore.dev>
References: <318034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318034#issuecomment-2197893281
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does Zig have it's own compiler backend for *C and C++* though? I would be very surprised, to say the least, if they managed to rig up clang to a different backend or write their own C/C++ compiler,

> One of my ideas is we could expand this and use Zig prebuilds to bootstrap nixpkgs since it's a static binary.

I do want to replace our current bootstrap tools set with just static binaries. I would hope after the FreeBSD native bootstrapped is upstreamed to maybe take a stab at at with Clang.
