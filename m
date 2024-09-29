From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: fix missing Gnome launcher icon
Date: Sun, 29 Sep 2024 11:48:53 +0000
Message-ID: <345187.c2381325770@nixpkgs.nixlore.dev>
In-Reply-To: <345187@nixpkgs.nixlore.dev>
References: <345187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345187#issuecomment-2381325770
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I want to know how it works on other wms...

Googling a bit, I found this:
https://wiki.archlinux.org/title/Desktop_entries

> .desktop files of type Application must have the executable bit set to be launched by dde-open

dde-open is something from Deepin DE.

https://dev.to/ha7shu/how-to-create-a-desktop-entry-in-linux-23p9
