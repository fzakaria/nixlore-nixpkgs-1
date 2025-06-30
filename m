From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Mon, 30 Jun 2025 07:20:48 +0000
Message-ID: <365057.c3018073538@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-3018073538
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe the existing `lib.systems.inspect` functionality offers everything we need here and we can just define patterns? But I think we should figure out what we want these checks to look like before migrating them across the tree. @alyssais Do you have any opinions on this?

Not especially, although reusing an existing mechanism sounds nice if it's workable.
