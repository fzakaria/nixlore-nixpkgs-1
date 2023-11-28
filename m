From: "Thlr" <Thlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian shader error on nixos 24.05
Date: Tue, 28 Nov 2023 17:24:35 +0000
Message-ID: <270699.c1830344704@nixpkgs.nixlore.dev>
In-Reply-To: <270699@nixpkgs.nixlore.dev>
References: <270699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270699#issuecomment-1830344704
X-GitHub-Login: Thlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp unfortunately it seems I will not be able to test that.

I made my system follow `nixos-23.11` - as well as home-manager's `release-23.11` - to get a functional configuration again. I then reverted back to the faulty 24.05 unstable version and obsidian still launched fine.

I guess some caching issue is plausible.
