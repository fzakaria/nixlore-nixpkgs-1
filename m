From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce 10.13 Libc
Date: Mon, 03 Jun 2024 21:40:13 +0000
Message-ID: <273012.c2146172598@nixpkgs.nixlore.dev>
In-Reply-To: <273012@nixpkgs.nixlore.dev>
References: <273012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273012#issuecomment-2146172598
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build --pure --arg system '"x86_64-darwin"' -A darwin.'"10.13.6"'.Libc` works though, no? That attrset isn't actually a derivation so it's not meant to be built. Not sure why it's missing the xpc argument when called that way but I'm not sure it matters.
