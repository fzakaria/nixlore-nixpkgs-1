From: "dvasek-nic" <dvasek-nic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Knot-dns backup gives error: (unknown system error)
Date: Wed, 10 Jul 2024 10:42:31 +0000
Message-ID: <325996.c2220167369@nixpkgs.nixlore.dev>
In-Reply-To: <325996@nixpkgs.nixlore.dev>
References: <325996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325996#issuecomment-2220167369
X-GitHub-Login: dvasek-nic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you can specify any directory - either already existing (it should be empty) or a directory which is to be created. My impression was that it isn't your goal to create a single backup as `/var/spool/backup`, it just looks unusual.
