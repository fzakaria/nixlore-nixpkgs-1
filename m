From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Thu, 29 Aug 2024 03:33:47 +0000
Message-ID: <335751.c2316648411@nixpkgs.nixlore.dev>
In-Reply-To: <335751@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#issuecomment-2316648411
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  if we would extract the unrelated changes and merge them already to make this PR smaller

Changes for the Modrinth App are now in https://github.com/NixOS/nixpkgs/pull/336494 and `yarnConfigHook` in https://github.com/NixOS/nixpkgs/pull/338093. I'll make a follow up PR for Treedome when this and the latter are merged since there's no other good way for it to use this hook right now; I'd also prefer the Modrinth App PR be merged prior to this as it'll be a bit easier to rebase on lol
