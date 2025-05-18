From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2025-05-18
Date: Sun, 18 May 2025 23:41:02 +0000
Message-ID: <408546.c2889278995@nixpkgs.nixlore.dev>
In-Reply-To: <408546@nixpkgs.nixlore.dev>
References: <408546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408546#issuecomment-2889278995
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Searching for in-tree usage, luasnip is the only consumer of `jsregexp` explicitly. Will just hold that bump back to not break luasnip.
