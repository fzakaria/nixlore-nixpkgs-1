From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainer-list: fix data published without consent
Date: Sun, 10 Dec 2023 02:16:19 +0000
Message-ID: <273146.c1848835907@nixpkgs.nixlore.dev>
In-Reply-To: <273146@nixpkgs.nixlore.dev>
References: <273146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273146#issuecomment-1848835907
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nonetheless, GitHub is special compared to the other information in the sense that it is used by automation to perform actions, e.g. https://github.com/NixOS/ofborg/blob/de415d372959b7e6fc6b2f6c95f0c21e5010348d/ofborg/src/maintainers.nix#L80.

Well, after years of `maintainers/maintainer-list.nix` being present without a mandatory `github` field, `ofborg` not being able to cope with records without it should be considered a bug, and not an excuse for suddenly making a promising project exclusionist. Luckily, it could be worked around easily (https://github.com/NixOS/ofborg/pull/665/commits/85d9a30519a4e7f7e090b0506711119b2690bed6), and extending the automation (e.g. https://github.com/NixOS/ofborg/issues/663) also seems doable.
