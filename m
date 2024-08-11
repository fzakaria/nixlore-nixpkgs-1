From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing KDE Plasma 6 breaks existing GNOME installation
Date: Sun, 11 Aug 2024 19:54:24 +0000
Message-ID: <333747.c2282871062@nixpkgs.nixlore.dev>
In-Reply-To: <333747@nixpkgs.nixlore.dev>
References: <333747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333747#issuecomment-2282871062
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would say this is KDE bug/misfeature. Apps should not be changing user’s config without their consent.

I *think* the user has to change their theme in Plasma's system settings for this to happen, so I wouldn't say it's against the user's consent. It's just not immediately obvious that changing the GTK theme in Plasma affects all desktops. Changing your GTK theme in Gnome Tweaks will also affect GTK in Plasma, so it's not just a Plasma-specific quirk.
