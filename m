From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix local dependencies; help needed to add rquickshare
Date: Mon, 06 May 2024 16:28:11 +0000
Message-ID: <307840.c2096442061@nixpkgs.nixlore.dev>
In-Reply-To: <307840@nixpkgs.nixlore.dev>
References: <307840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307840#issuecomment-2096442061
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is but yarn2nix is the only thing that supports it.

https://github.com/NixOS/nixpkgs/blob/master/doc%2Flanguages-frameworks%2Fjavascript.section.md
There's an example for how the pkgConfig property is used in there, but I *think* you can just replace it with the new derivation.

pkgConfig.core_libs = derivation
