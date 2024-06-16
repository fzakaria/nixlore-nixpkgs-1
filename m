From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Sun, 16 Jun 2024 15:47:39 +0000
Message-ID: <294314.c2171749388@nixpkgs.nixlore.dev>
In-Reply-To: <294314@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#issuecomment-2171749388
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did it build for you locally? Ofborg didn't even evaluate the PR successfully. Try to build it locally after you rebase onto latest `master`.

Yes, but somehow it broke when I rebased over master.
Maybe I should set strictDeps as false, at least to build it.

P.S.: it is working on my machine. Now I will run the tests!
