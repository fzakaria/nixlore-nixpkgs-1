From: "erolm-a" <erolm-a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Tue, 18 Aug 2026 10:27:08 +0000
Message-ID: <363068.c5326897985@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-5326897985
X-GitHub-Login: erolm-a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<del>EDIT, but if my understanding is not wrong, every GTK app basically ships with its own index of used assets that is made available by `glib-compile-schemas`. For runtime-only dependencies they instead rely on `dconf`. Again, I never worked on GTK. </del>

EDIT again: basically some special plugins like IM, printers rely on special caching to avoid searching on `GTK_PATH` every time but just once. But for others it's just pure enumeration..
