From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Sat, 17 Aug 2024 04:46:02 +0000
Message-ID: <332957.c2294624936@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2294624936
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fixes for Rust 1.80 should be backwards compatible, so bumping the MSRV in a way that breaks 1.79 (and hence Nixpkgs 24.05) compatibility is a separate decision.

We might backport rust 1.80 as a separate version at some point i.e. if would be required for firefox, but it's very unlikely that we would change the default rust version in 24.05.
