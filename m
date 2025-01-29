From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgloader: man page missing
Date: Wed, 29 Jan 2025 10:31:41 +0000
Message-ID: <377042.c2621253494@nixpkgs.nixlore.dev>
In-Reply-To: <377042@nixpkgs.nixlore.dev>
References: <377042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377042#issuecomment-2621253494
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream seems to provide one (https://github.com/dimitri/pgloader/blob/70f355767018cc1d2770948563100b328fcc3f26/Makefile#L243), so this is likely just a missing install command in the derivation.

It seems it doesn't? That makefile references the existence a manpage (for the Mac build only?) but there is no manpage to be found anywhere.

The manpage in Debian comes from help2man (it is just the program's --help).
