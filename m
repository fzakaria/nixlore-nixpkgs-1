From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: use CARGO_BUILD_RUSTFLAGS
Date: Tue, 17 Oct 2023 22:21:21 +0000
Message-ID: <261727.c1767280712@nixpkgs.nixlore.dev>
In-Reply-To: <261727@nixpkgs.nixlore.dev>
References: <261727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261727#issuecomment-1767280712
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this documented somewhere? To me the [documentation](https://doc.rust-lang.org/cargo/reference/config.html#buildrustflags) implies they're aliases for each other.

It's not documented as such at all, but that's how it works. So it's unclear whether that's intentional or not.
