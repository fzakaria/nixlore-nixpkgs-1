From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Mon, 19 Aug 2024 14:15:45 +0000
Message-ID: <332957.c2296689107@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2296689107
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~`bson` and therefore~~ `jen` is broken. This causes the build of `runiq` to fail. I opened https://github.com/NixOS/nixpkgs/pull/335826 to work around this, ~~since making `bson` work with newer Rust seems like a major undertaking to me.~~ while waiting for upstream
