From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.statistics: 1.6.0 -> 1.6.7
Date: Mon, 15 Jul 2024 02:25:20 +0000
Message-ID: <319391.c2227606897@nixpkgs.nixlore.dev>
In-Reply-To: <319391@nixpkgs.nixlore.dev>
References: <319391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319391#issuecomment-2227606897
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@StefanoDeVuono, that error should probably happen on 1.6.0 and 1.6.4 too. If you look at [VRML's package definition](https://github.com/NixOS/nixpkgs/blob/30bdff1c6b99aa7a5daadd7745f9011120b4b475/pkgs/development/octave-modules/vrml/default.nix#L33-L40), I marked VRML as broken when I first created it, because I was having issues getting runtime dependencies working and never got around to fixing everything.

You should be fine to push up your change from 1.6.0 to 1.6.7 along with your other changes.
