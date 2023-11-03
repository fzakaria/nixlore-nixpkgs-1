From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.sphinxcontrib_newsfeed: fix build
Date: Fri, 03 Nov 2023 03:42:01 +0000
Message-ID: <264924.c1791857569@nixpkgs.nixlore.dev>
In-Reply-To: <264924@nixpkgs.nixlore.dev>
References: <264924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264924#issuecomment-1791857569
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen similar examples.
When `setup.py check` runs, it complains that it can't find a package it shouldn't need. I added pytestCheckHook to that package, and the error disappeared.
I don't look into the cause, but I think the legacy setup.py is causing some bug.
