From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Wed, 14 Aug 2024 08:23:47 +0000
Message-ID: <332957.c2288141193@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2288141193
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [ ] rustic-rs @NobbZ

I just checked, 0.7.0 (most recent release) fails to build with rust 1.80 (per hydra logs). Though I was able to build current `main` of rustic locally.

I reached out to the maintainers of rustic to ask if a release is planned soonish.

Depending on the answer, I will try to find a good dev snapshot.
