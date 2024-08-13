From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: make meta.position overridable
Date: Tue, 13 Aug 2024 15:58:46 +0000
Message-ID: <295973.c2286598811@nixpkgs.nixlore.dev>
In-Reply-To: <295973@nixpkgs.nixlore.dev>
References: <295973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295973#issuecomment-2286598811
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from my related pr:

> I can find both good and bad cases in the diff, i reckon most of the bad ones come from `inherit (some-package) meta;` which now becomes a major foot-gun

As such i'd like an entry into the release notes and some documentation covering this foot-gun
