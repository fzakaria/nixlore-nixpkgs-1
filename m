From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invidious: Stopped working with inv-sig-helper?
Date: Thu, 12 Jun 2025 20:47:45 +0000
Message-ID: <415116.c2968114971@nixpkgs.nixlore.dev>
In-Reply-To: <415116@nixpkgs.nixlore.dev>
References: <415116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415116#issuecomment-2968114971
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, more or less. And not only that, but I downgraded the invidious package to the one from the parent commit of the merge above (8406224e30c258025cb8b31704bdb977a8f1f009), and now it's working!

So thanks for the fix :) But it's still disfunctional for me in the current master.
