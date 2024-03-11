From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A definition for option `services.gpg-agent.pinentryFlavor' is not of type `null or one of "curses", "gtk2", "gnome2", "qt", "emacs"'.
Date: Mon, 11 Mar 2024 12:30:03 +0000
Message-ID: <294698.c1988331537@nixpkgs.nixlore.dev>
In-Reply-To: <294698@nixpkgs.nixlore.dev>
References: <294698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294698#issuecomment-1988331537
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I had the same issue but I wasn't using `tty`, I was using `gnome3` which isn't accepted anymore even though the package still exists. `gnome2` is accepted though, and it uses the `pinentry-gnome3` package.
