From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-wide: Replace unsupported dontCheck with doCheck attribute
Date: Mon, 29 Apr 2024 21:02:24 +0000
Message-ID: <307838.c2083656569@nixpkgs.nixlore.dev>
In-Reply-To: <307838@nixpkgs.nixlore.dev>
References: <307838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307838#issuecomment-2083656569
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I  believe this is a serious inconsistency in Nixpkgs.
Remembering if we should set `doPhase` instead of `dontPhase` is a bit silly.
