From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] python3Packages.structlog: 25.3.0 -> 25.4.0
Date: Thu, 03 Jul 2025 09:23:23 +0000
Message-ID: <422023.c3031542976@nixpkgs.nixlore.dev>
In-Reply-To: <422023@nixpkgs.nixlore.dev>
References: <422023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422023#issuecomment-3031542976
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

25.05 now also needs fixes for python 3.13, see e.g.
https://hydra.nixos.org/eval/1816604?filter=structlog#tabs-still-fail

As [the changelog](https://github.com/hynek/structlog/blob/25.4.0/CHANGELOG.md) doesn't look scary, I assume we'd pick the whole update like this?
