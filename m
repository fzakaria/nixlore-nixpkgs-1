From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gmt: 6.4.0 -> 6.5.0
Date: Sun, 29 Sep 2024 16:23:07 +0000
Message-ID: <340707.c2381416048@nixpkgs.nixlore.dev>
In-Reply-To: <340707@nixpkgs.nixlore.dev>
References: <340707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340707#issuecomment-2381416048
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for using passthru.updateScript, this won't be needed once we use fetchFromGitHub, as all automatic updating programs are capable of detecting new GitHub releases reliably.

are you sure about that? I have some counter-examples, for example Ifcopenshell. Maybe there are some conditions (like the format of the tag or something)?

> @autra do you use gmt directly? or only as a dependency? Maybe you'd have an idea how to install this histogram module? It might be a cmake flag missing ...

Ah no, it's just a broken package that popped up when trying to update geos (which one on the dependencies of gmt), sorry!
