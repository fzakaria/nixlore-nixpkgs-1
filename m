From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: build defaultentry not bootstrap
Date: Tue, 05 Nov 2024 06:37:28 +0000
Message-ID: <353753.c2456356024@nixpkgs.nixlore.dev>
In-Reply-To: <353753@nixpkgs.nixlore.dev>
References: <353753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353753#issuecomment-2456356024
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this would have to be gated on OCaml version. `defaultentry` only works as of recently

ok. everything older than 5.2 uses `world; bootstrap; world.opt` and 5.2 and newer will use `defaultentry`.
