From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: switch to cargoHash
Date: Sun, 14 Jul 2024 16:40:52 +0000
Message-ID: <327127.c2227408598@nixpkgs.nixlore.dev>
In-Reply-To: <327127@nixpkgs.nixlore.dev>
References: <327127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327127#issuecomment-2227408598
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was it always? For a while I thought `cargoHash` was the anti-pattern, due to the reasons I mentioned in #327063

https://nixos.org/manual/nixpkgs/unstable/#rust

As the documentation shows, using `cargoHash` is the recommended way. It however mentioned two kinds of situations where cargoLock should be used: 1. in a project itself 2. contains git hashes.
