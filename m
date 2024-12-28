From: "kleifgch" <kleifgch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: fix dbus service location
Date: Sat, 28 Dec 2024 20:09:58 +0000
Message-ID: <368873.c2564426386@nixpkgs.nixlore.dev>
In-Reply-To: <368873@nixpkgs.nixlore.dev>
References: <368873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368873#issuecomment-2564426386
X-GitHub-Login: kleifgch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your comments!
I did not previously think about that change in upstream, but you're right that it is relevant.
That change is 8 months old and has landed well before the 3.14.3 that is currently in nixpkgs.
That has not fixed the problem yet, because the applied path explicitly overrides that again.
I just tried removing the patch entirely and the service indeed gets installed correctly now,
so this is probably the best solution.
