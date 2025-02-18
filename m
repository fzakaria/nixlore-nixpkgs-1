From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdepackages.kate: missing icons on non-kde / gnome
Date: Tue, 18 Feb 2025 15:39:15 +0000
Message-ID: <383116.c2666084761@nixpkgs.nixlore.dev>
In-Reply-To: <383116@nixpkgs.nixlore.dev>
References: <383116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383116#issuecomment-2666084761
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See https://invent.kde.org/frameworks/kiconthemes/-/issues/3

If I see that right this has already been implemented in kate 9 months ago. 

> It is not included intentionally, because it's not a hard dependency.

nix repl also just revealed to me that `qtsvg` is a buildInput of `kiconthemes`, which is a propagatedBuildInputs of `kate`. Isnt qtsvg supposed to be a dependency already because of this or did i missunderstand propagatedBuildInputs? This also seems to be the case on other distributions at least.
