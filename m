From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Tue, 09 Jul 2024 18:01:32 +0000
Message-ID: <325037.c2218333501@nixpkgs.nixlore.dev>
In-Reply-To: <325037@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#issuecomment-2218333501
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed some change to hopefully bring the service on par with the desired hardening status. Though I still can't seem to figure out why the NixOS test is failing for me, logs indicate that it's something to do with KVM modules in my kernel but I'd appreciate someone testing to see if it's failing for them as well.
