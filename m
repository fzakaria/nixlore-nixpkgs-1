From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw support xvidcore
Date: Fri, 09 Feb 2024 22:52:53 +0000
Message-ID: <287540.c1936708572@nixpkgs.nixlore.dev>
In-Reply-To: <287540@nixpkgs.nixlore.dev>
References: <287540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287540#issuecomment-1936708572
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would this cause a massive rebuild. Things appear to be properly gated to me.

`optionalString` becomes `""` on false which changes the derivation.
