From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser segfaults when saving an image on wayland
Date: Sat, 27 Apr 2024 13:34:11 +0000
Message-ID: <307095.c2080673150@nixpkgs.nixlore.dev>
In-Reply-To: <307095@nixpkgs.nixlore.dev>
References: <307095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307095#issuecomment-2080673150
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I experience the same issue on both Firefox and Tor Browser.

I managed to solve the problem in Firefox by deleting `~/.config/dconf`, hope that helps.
But every time I try to save something in Tor Browser the problem is back.
