From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamemode scripts are not merged
Date: Fri, 27 Sep 2024 22:30:16 +0000
Message-ID: <343575.c2380232624@nixpkgs.nixlore.dev>
In-Reply-To: <343575@nixpkgs.nixlore.dev>
References: <343575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343575#issuecomment-2380232624
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe support for this could be added directly to `pkgs.formats.ini` (as an option)?

If this is indeed a custom format, this would seem like the right thing to do to me.

We already have an option to represent lists as duplicate keys, so an option like it could absolutely be a thing. Looking into the code, you'd have to touch a bunch of the core generator functions to do this but it should be doable.
