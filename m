From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling Geoclue2 should enable services.avahi
Date: Wed, 30 Oct 2024 23:55:02 +0000
Message-ID: <329522.c2448693154@nixpkgs.nixlore.dev>
In-Reply-To: <329522@nixpkgs.nixlore.dev>
References: <329522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329522#issuecomment-2448693154
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original problem was #321121, but it looks like this can still be handled better. Maybe NMEA should be disabled by default, since most desktops & laptops don't have GPS tracking. It would at least get rid of this misleading error for most users.

Then if GPS support is really needed, and NMEA is explicitly enabled, Avahi could be automatically enabled.
