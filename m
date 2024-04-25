From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME does not have a cursor style by default
Date: Thu, 25 Apr 2024 17:48:08 +0000
Message-ID: <306678.c2077832856@nixpkgs.nixlore.dev>
In-Reply-To: <306678@nixpkgs.nixlore.dev>
References: <306678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306678#issuecomment-2077832856
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adwaita is the default value in the schema:

https://gitlab.gnome.org/GNOME/gsettings-desktop-schemas/-/blob/b5ef1fcf0be8d60b3c24e8faf231df3bc810b7e4/schemas/org.gnome.desktop.interface.gschema.xml.in#L181

Maybe some app unsets it? I recall KDE Plasma messing up some GNOME theme settings in the past.

Are you able to reproduce it in a clean VM/fresh install from the get go?
