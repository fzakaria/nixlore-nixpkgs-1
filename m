From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabling system.etc.overlay = true throws away everything in /etc like /etc/ssh/known_hosts and /etc/shadow. Locking you out
Date: Thu, 13 Jun 2024 09:03:39 +0000
Message-ID: <319524.c2165062420@nixpkgs.nixlore.dev>
In-Reply-To: <319524@nixpkgs.nixlore.dev>
References: <319524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319524#issuecomment-2165062420
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is because we don't migrate the old `/etc` on switch.  This is a nasty deficiency. IDK if we can fix it though
