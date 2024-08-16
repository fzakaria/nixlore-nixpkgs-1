From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Fri, 16 Aug 2024 16:52:25 +0000
Message-ID: <332957.c2293839649@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2293839649
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#335154 fixes lorri; normally, we would backport our releases. Rust 1.80 isn't available in 24.05 though, correct? The change to `time` likely isn't an issue there, but now that we're targeting 1.80, it would be nice to make some other updates (there are PRs already e.g. for LazyLock)
