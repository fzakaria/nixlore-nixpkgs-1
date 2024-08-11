From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing KDE Plasma 6 breaks existing GNOME installation
Date: Sun, 11 Aug 2024 21:37:07 +0000
Message-ID: <333747.c2282897486@nixpkgs.nixlore.dev>
In-Reply-To: <333747@nixpkgs.nixlore.dev>
References: <333747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333747#issuecomment-2282897486
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nope, this happened automatically when I started a plasma session through gdm, without me otherwise changing any settings.

Oh yeah that does make sense too. Plasma would want to set your GTK theme to Breeze immediately otherwise apps would look out of place until you manually change your settings.

I wonder if there is some type of `GTK_HOME` variable that could be set so that the Plasma session can have its own GTK config location.
