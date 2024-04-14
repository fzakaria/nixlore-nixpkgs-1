From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mediathekview: Add desktop file and add JVM options
Date: Sun, 14 Apr 2024 13:06:07 +0000
Message-ID: <278357.c2054056091@nixpkgs.nixlore.dev>
In-Reply-To: <278357@nixpkgs.nixlore.dev>
References: <278357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278357#issuecomment-2054056091
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking into it more, I'd say we should just remove the mediathek and MediathekView_ipv4 wrappers and keep our wrapper for MediathekView.

MediathekView_Portable just adds "Einstellungen/.mediathek3" as the first arg, so I'd say we can skip it.
