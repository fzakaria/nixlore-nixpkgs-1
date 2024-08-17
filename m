From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tauri: 2.0.0-rc.2 -> 1.7.1-unstable-2024-08-16
Date: Sat, 17 Aug 2024 10:43:49 +0000
Message-ID: <335334.c2294823126@nixpkgs.nixlore.dev>
In-Reply-To: <335334@nixpkgs.nixlore.dev>
References: <335334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335334#issuecomment-2294823126
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't check them due to limited resource and these packages may still fail due to other crates not compatible with rust 1.80. But this PR basically just revert https://github.com/NixOS/nixpkgs/pull/334771 and provide a better fix.

> In that case, maybe it makes sense just to switch cargo-tauri to this version across the board, and update to 2 once it's out?

I thought we need a cargo-tauri_1 package anyway since those packages need to be [migrated](https://v2.tauri.app/start/migrate/from-tauri-1/). Even if  tauri 2 is released they may take a long time to migrate. And it's very likely not all those packages will be migrated at the same time.
