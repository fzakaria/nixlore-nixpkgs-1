From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Mon, 18 Nov 2024 00:11:10 +0000
Message-ID: <356622.c2481693306@nixpkgs.nixlore.dev>
In-Reply-To: <356622@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#issuecomment-2481693306
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure how other Python based packages handle this, so I guess that's something to look into.
Theoretically there is no need to turn this into a proper executable, it would also be possible to just run it via python through a wrapper script that takes the place of the binary.
But I'm unsure what's the norm and best practice on Nixpkgs.

I'm going to bed now, if I find time tommorow, I will look into it.
