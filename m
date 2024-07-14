From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: switch to cargoHash
Date: Sun, 14 Jul 2024 16:29:35 +0000
Message-ID: <327127.c2227405685@nixpkgs.nixlore.dev>
In-Reply-To: <327127@nixpkgs.nixlore.dev>
References: <327127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327127#issuecomment-2227405685
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't mind either way for my package, but shouldn't we wait for consensus on #327063 before?

I believe we've never made consensus on "regular rust packages should also use Cargo.lock" (no git dependencies, no cargo lock hacks), it is always considered as an anti-pattern
