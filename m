From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry
Date: Sun, 14 Jan 2024 23:41:16 +0000
Message-ID: <281034.c1891113369@nixpkgs.nixlore.dev>
In-Reply-To: <281034@nixpkgs.nixlore.dev>
References: <281034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281034#issuecomment-1891113369
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to have been already fixed on master

#280522, to be precise.

Workaround: `nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/48eaf250701d20017dfbd8cde3bcf53226910605.tar.gz --packages poetry`

Closing.
