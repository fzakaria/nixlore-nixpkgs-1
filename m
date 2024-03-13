From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add styleguide on use of `with` to CONTRIBUTING.md
Date: Wed, 13 Mar 2024 16:12:35 +0000
Message-ID: <294383.c1994829602@nixpkgs.nixlore.dev>
In-Reply-To: <294383@nixpkgs.nixlore.dev>
References: <294383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294383#issuecomment-1994829602
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres this PR does not "banish" the use of `with` at all.  instead it only restricts its usage in specific scenarios that are widely considered confusing and hard to read.

for example, nested `with` makes it hard to tell where an identifier is coming from.
