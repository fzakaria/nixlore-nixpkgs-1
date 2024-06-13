From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mediathekview: Add desktop file and add JVM options
Date: Thu, 13 Jun 2024 20:16:55 +0000
Message-ID: <278357.c2166690211@nixpkgs.nixlore.dev>
In-Reply-To: <278357@nixpkgs.nixlore.dev>
References: <278357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278357#issuecomment-2166690211
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, time really is fleeting... Sory, I forgot abou this.

> After looking into it more, I'd say we should just remove the mediathek and MediathekView_ipv4 wrappers and keep our wrapper for MediathekView.
> 
> MediathekView_Portable just adds "Einstellungen/.mediathek3" as the first arg, so I'd say we can skip it.

Done. I also added  an entry to the release notes.

> I'd very much appreciate it if this gets merged in time to make it into the upcoming 24.05 stable release,

Well, that's too late now, but I can do a backport once this is merged.
