From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: Avoid allocating intermediate attrset when parsing skeleton list
Date: Fri, 24 Nov 2023 04:41:08 +0000
Message-ID: <269559.c1825140034@nixpkgs.nixlore.dev>
In-Reply-To: <269559@nixpkgs.nixlore.dev>
References: <269559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269559#issuecomment-1825140034
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we do this frequently enough to care about that allocation cost? I wouldn't think so.

Not really, no. But it looks ugly for no reason.
