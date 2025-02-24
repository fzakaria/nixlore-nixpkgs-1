From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: fix placeholder values in sunshine.desktop
Date: Mon, 24 Feb 2025 08:25:26 +0000
Message-ID: <377071.c2677713270@nixpkgs.nixlore.dev>
In-Reply-To: <377071@nixpkgs.nixlore.dev>
References: <377071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377071#issuecomment-2677713270
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would suggest `Exec=gio launch /run/current-system/sw/share/applications/sunshine_terminal.desktop` instead, for reasons outlined in #308324

That's worse. The path may not even exist, for example if you are using `nix profile` or home-manager. This is not perfect here but at least makes sense.
