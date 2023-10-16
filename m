From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifywm: make links to .desktop file and icons
Date: Mon, 16 Oct 2023 16:43:25 +0000
Message-ID: <261433.c1764873866@nixpkgs.nixlore.dev>
In-Reply-To: <261433@nixpkgs.nixlore.dev>
References: <261433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261433#issuecomment-1764873866
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be changed to a `symlinkJoin` instead to avoid any manual copying to `$out` at all
