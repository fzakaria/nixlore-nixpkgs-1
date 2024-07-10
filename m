From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Knot-dns backup gives error: (unknown system error)
Date: Wed, 10 Jul 2024 10:37:46 +0000
Message-ID: <325996.c2220155829@nixpkgs.nixlore.dev>
In-Reply-To: <325996@nixpkgs.nixlore.dev>
References: <325996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325996#issuecomment-2220155829
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I don't understand the second part. According to https://www.knot-dns.cz/docs/3.3/html/operation.html#online-backup a user can specify an empty directory when he want to create a backup. As far as I can understand, some nixos policies are preventing the `knotd` process from writing into the directory which user specifies at his will. Do I understand it incorrectly?
