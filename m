From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/strings: Add makeIncludePath
Date: Tue, 19 Mar 2024 19:08:37 +0000
Message-ID: <296237.c2007932423@nixpkgs.nixlore.dev>
In-Reply-To: <296237@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237#issuecomment-2007932423
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think `C_INCLUDE_PATH` should be automatically setup by stdenv, but i suppose it could be useful to have more precise control, especially when working with programs that parse c headers at runtime for ffi.

the ffi gem seems to manage headers and libs loading itself
