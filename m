From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add ypbind-mt package
Date: Sat, 10 Aug 2024 15:24:47 +0000
Message-ID: <333099.c2282185549@nixpkgs.nixlore.dev>
In-Reply-To: <333099@nixpkgs.nixlore.dev>
References: <333099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333099#issuecomment-2282185549
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is the preferable solution and made a commit for this.

Usually we prefer to use the pristine source code, so that we have more control over the build process.
It became more pronounced since the [xzdoor incident](https://github.com/Getshell/xzDoor).

But for now let's pick the tarball.
