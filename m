From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrsets: remove copies of recurseIntoAttrs, add recurseIntoAttrsIf
Date: Mon, 23 Dec 2024 00:26:31 +0000
Message-ID: <367489.c2558681448@nixpkgs.nixlore.dev>
In-Reply-To: <367489@nixpkgs.nixlore.dev>
References: <367489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367489#issuecomment-2558681448
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't get the motivation behind this change, can you explain it more?

I want to parametrize whether some kind of builder would recurse into a attrset based on a condition and found this low hanging fruit while I was looking for a way to do it.
