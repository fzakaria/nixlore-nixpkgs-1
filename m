From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount: 2.3.6 -> 3.0.0
Date: Tue, 30 Jul 2024 15:06:08 +0000
Message-ID: <328055.c2258580628@nixpkgs.nixlore.dev>
In-Reply-To: <328055@nixpkgs.nixlore.dev>
References: <328055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328055#issuecomment-2258580628
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be reasonable to have both versions in nixpkgs? We could set version 3 as the default while keeping version 2 available for programs like fava [...]

If and only if 2 and 3 are compatible and using 3 on CLI while using 2 for fava does not result in users being unable to use one of both versions.

But TBH I would just wait until fava catches up!
