From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice: dark mode does not work
Date: Tue, 28 May 2024 17:05:59 +0000
Message-ID: <310578.c2135735441@nixpkgs.nixlore.dev>
In-Reply-To: <310578@nixpkgs.nixlore.dev>
References: <310578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310578#issuecomment-2135735441
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed a similar complaint in another issue:

https://github.com/NixOS/nixpkgs/issues/298926#issuecomment-2135399907

> This is because GTK3 has obscene semantics with respect to how themes load, seemingly `-dark` makes the theme inapplicable to GTK3 apps, for whatever reason. 

(Probably X11-only)
