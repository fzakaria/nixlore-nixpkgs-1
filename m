From: "dseum" <dseum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify: hash mismatch in fixed-output derivation for spotify-1.2.64.408 aarch64
Date: Thu, 29 May 2025 00:30:02 +0000
Message-ID: <411745.c2917907130@nixpkgs.nixlore.dev>
In-Reply-To: <411745@nixpkgs.nixlore.dev>
References: <411745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411745#issuecomment-2917907130
X-GitHub-Login: dseum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the [x86_64 url](https://web.archive.org/web/20250522130546/https://download.scdn.co/Spotify.dmg), and it gives me 1.2.61.443, which will cause hash mismatch as well. Maybe we need to just regress the version? Not sure if there's another fix because it seems the archive reprioritized the a previous snapshot.
