From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Thu, 04 Jul 2024 14:21:24 +0000
Message-ID: <272380.c2209116352@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2209116352
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For scenic-view, greenfoot and bluej, it looks like the root cause is openjfx-modular-sdk failing to build because it still internally depends on Perl:

https://gist.github.com/jchv/3968c400cb523b639afddd377c02a786

Not sure what Freenet is mad about though.

https://gist.github.com/jchv/e1d1a64f96835e41bc575afb5e21599c
