From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Thu, 04 Apr 2024 22:31:28 +0000
Message-ID: <294988.c2038366240@nixpkgs.nixlore.dev>
In-Reply-To: <294988@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#issuecomment-2038366240
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some minor suggestions here:
> * We should probably avoid prone-to-irrelevance naming like "legacy method" and "new method",

My intention is to remove the legacy reference as soon as possible (right after converting the code), however it requires some testing.

> especially for document anchors, which are hard to change without breaking hyperlinks.

Good point.
What do you think about removing the session marks and rewording?
