From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix lints `Arg to lib.optional is a list` `*Flags not a list`
Date: Wed, 28 Aug 2024 16:38:57 +0000
Message-ID: <337743.r2266780924@nixpkgs.nixlore.dev>
In-Reply-To: <337743@nixpkgs.nixlore.dev>
References: <337743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337743#pullrequestreview-2266780924
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Well the darwin rebuild count is over 5000 so either this needs to target staging or this needs to be fixed to rebuild 0. I'd prefer the latter.
