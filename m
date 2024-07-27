From: "werner291" <werner291@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing icons in Gajim
Date: Sat, 27 Jul 2024 21:13:33 +0000
Message-ID: <330506.c2254255832@nixpkgs.nixlore.dev>
In-Reply-To: <330506@nixpkgs.nixlore.dev>
References: <330506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330506#issuecomment-2254255832
X-GitHub-Login: werner291
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a hypothesis...

In Arch, that hack works fine because the system is managed imperatively, and that icon database update will happen eventually.
In Nix(OS), purity prevents that from working. Instead, we get that the icon database is not updated.

There's an option in `gtk-update-icon-cache` to not require a theme index; worth a shot maybe?
