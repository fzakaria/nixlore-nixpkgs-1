From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Sun, 07 Jul 2024 16:14:09 +0000
Message-ID: <325037.c2212497716@nixpkgs.nixlore.dev>
In-Reply-To: <325037@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#issuecomment-2212497716
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you're entirely about to override everything in the unit without significant difference - and no one knows upstream better than upstream! 

What if the end-user wants to change service settings, though? From the top of my head I can think of a case where the user wants to de-harden the service, or try to change its wants or after (e.g. for Postgres). Does systemd.packages allow overriding for such cases?
