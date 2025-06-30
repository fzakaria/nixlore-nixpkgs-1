From: "Bricklou" <Bricklou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: refresh package
Date: Mon, 30 Jun 2025 09:23:16 +0000
Message-ID: <421185.c3018427631@nixpkgs.nixlore.dev>
In-Reply-To: <421185@nixpkgs.nixlore.dev>
References: <421185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421185#issuecomment-3018427631
X-GitHub-Login: Bricklou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It was not needed to make it work and as far as I know, wayland/ozone is only necessary for nvidia users? And even then I'm not sure if they really need it on newer GPU drivers.

Hum, no ? Wayland/Ozone isn't tied to nvidia, it is there to actually run the browser in DE using wayland (like gnome or KDE).
Though, i don't know the details about the package requirements by itself.
