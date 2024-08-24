From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.apt: init at 2.8.0
Date: Sat, 24 Aug 2024 15:02:49 +0000
Message-ID: <337023.c2308423577@nixpkgs.nixlore.dev>
In-Reply-To: <337023@nixpkgs.nixlore.dev>
References: <337023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337023#issuecomment-2308423577
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 337023` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

PS: Looks good, I wanted to make sure this didn't try-and-fail to build on non-Linux platforms; I think this is due to `apt.meta.platforms`, so everything is working as expected.
