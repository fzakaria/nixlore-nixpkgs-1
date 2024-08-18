From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.luvit-meta: init at 2024-01-20
Date: Sun, 18 Aug 2024 18:55:05 +0000
Message-ID: <331008.c2295356238@nixpkgs.nixlore.dev>
In-Reply-To: <331008@nixpkgs.nixlore.dev>
References: <331008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331008#issuecomment-2295356238
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I also run vim-plugins-updater itself to generate the generated.nix change too? I wasn't sure if that was going to attempt to update all plugin revs.

It will, just commit only changes related to this plugin (as it is done in other PRs: [1](https://github.com/NixOS/nixpkgs/pull/334228/files#diff-54bef7a6c9c5497e77086f7935fbfe5c45e285f36f12f15b7044f42430e8e3eb), [2](https://github.com/NixOS/nixpkgs/pull/329264/files#diff-54bef7a6c9c5497e77086f7935fbfe5c45e285f36f12f15b7044f42430e8e3eb), [3](https://github.com/NixOS/nixpkgs/pull/334213/files#diff-54bef7a6c9c5497e77086f7935fbfe5c45e285f36f12f15b7044f42430e8e3eb))
