From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A definition for option `services.gpg-agent.pinentryFlavor' is not of type `null or one of "curses", "gtk2", "gnome2", "qt", "emacs"'.
Date: Mon, 11 Mar 2024 13:02:09 +0000
Message-ID: <294698.c1988391141@nixpkgs.nixlore.dev>
In-Reply-To: <294698@nixpkgs.nixlore.dev>
References: <294698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294698#issuecomment-1988391141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that is another oversight in the aliases definitions. Regardless, home-manager should migrate away from using them rather sooner than later.
