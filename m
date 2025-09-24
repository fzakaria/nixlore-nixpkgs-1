From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invidious: Stopped working with inv-sig-helper?
Date: Wed, 24 Sep 2025 13:17:47 +0000
Message-ID: <415116.c3328389149@nixpkgs.nixlore.dev>
In-Reply-To: <415116@nixpkgs.nixlore.dev>
References: <415116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415116#issuecomment-3328389149
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks to me like nixpkgs does not currently have support for building deno packages, which invidious-companion is.

There is work ongoing, but it has been ongoing for some time. I do not think it will happen soon, just by having skimmed the history of multiple PRs, of which this seems to be the latest https://github.com/NixOS/nixpkgs/pull/419255.

Maybe we could do a binary package? They are distributing binaries but not in a particularly versioned way, I am not sure that is acceptable. https://github.com/iv-org/invidious-companion/releases
