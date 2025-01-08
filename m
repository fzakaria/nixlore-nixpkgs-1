From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-tauri: 2.1.1 -> 2.2.0
Date: Wed, 08 Jan 2025 00:08:38 +0000
Message-ID: <370500.c2576456120@nixpkgs.nixlore.dev>
In-Reply-To: <370500@nixpkgs.nixlore.dev>
References: <370500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370500#issuecomment-2576456120
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that the updater is a [built-in feature of Tauri](https://v2.tauri.app/plugin/updater/)

This is slightly misleading, as generating updater artifacts and some configuration for signing, remotes, etc. is built into this CLI, but the APIs themselves are in individual crates vendored by packages

> would it be feasible to automate its removal in cargo-tauri.hook?

So i'm not too sure on this. I'll look into it further when I have the time, but from what I know, this would probably be a good bit of effort but still wouldn't consistently fix this issue
