From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: 2.3.0 -> 2.3.2
Date: Wed, 02 Jul 2025 08:42:39 +0000
Message-ID: <420603.c3026987650@nixpkgs.nixlore.dev>
In-Reply-To: <420603@nixpkgs.nixlore.dev>
References: <420603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420603#issuecomment-3026987650
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... but I also get this with `nix run nixpkgs#etherpad-lite`, am I using the software incorrectly or is there a bug in the package?

Etherpad expects configuration files at some hardcoded paths. You may run it using `nix run .#etherpad-lite -- --settings etherpad-settings.json --credentials etherpad-credentials.json --sessionkey etherpad-sessionkey.txt`, see https://github.com/NixOS/nixpkgs/pull/404423#issuecomment-2853479245
Yes, this is very counterintuitive.
