From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ayugram-desktop: init at 4.16.8
Date: Tue, 14 May 2024 17:25:47 +0000
Message-ID: <307584.c2110760294@nixpkgs.nixlore.dev>
In-Reply-To: <307584@nixpkgs.nixlore.dev>
References: <307584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307584#issuecomment-2110760294
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And please make sure you are allowed to use the official telegram-desktop API key for this thirdparty client, or you should provide your own.

64gram in nixpkgs uses default official keys from `telegram-desktop`. The [issue](https://github.com/NixOS/nixpkgs/issues/257056) and PRs [[1]](https://github.com/NixOS/nixpkgs/issues/294909) [[2]](https://github.com/NixOS/nixpkgs/issues/294736) doesn't mention it.
Official prebuilt packages, [AUR](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=ayugram-desktop-git) and [ALT Linux](https://packages.altlinux.org/en/sisyphus/srpms/ayugram-desktop/specfiles/) uses [these](https://github.com/AyuGram/AyuGramDesktop/blob/5566a8ca0abe448a7f1865222b64b68ed735ee07/docs/building-linux.md?plain=1#L32) API keys, would it be okay to use them? I used my own for now.
