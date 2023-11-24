From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.matchAttrs: Avoid some list allocations when walking structure
Date: Fri, 24 Nov 2023 11:13:43 +0000
Message-ID: <269552.c1825519994@nixpkgs.nixlore.dev>
In-Reply-To: <269552@nixpkgs.nixlore.dev>
References: <269552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269552#issuecomment-1825519994
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Umm, what does this function even do? The docs are very mysterious, there are no tests, and no code comments. Makes this very hard to review. Could you improve this a bit?
