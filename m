From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgmatic: change the default value
Date: Sat, 10 Aug 2024 09:05:41 +0000
Message-ID: <332162.c2280480101@nixpkgs.nixlore.dev>
In-Reply-To: <332162@nixpkgs.nixlore.dev>
References: <332162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332162#issuecomment-2280480101
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally in a VM once with populated and once with empty `source_directories` and `repositories`. Although I think it is irrational to have both empty, it is ultimately the users responsibility  to populate both. With this change `borgmatic` at least does not fail to start.
One could argue about removing the `default` values and forcing the user at evaluation time to populate `repositories` and `source_directories`, but I'm fine either way.
