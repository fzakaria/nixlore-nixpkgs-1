From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonup-qt does not start
Date: Sun, 09 Jun 2024 21:27:58 +0000
Message-ID: <316005.c2156797795@nixpkgs.nixlore.dev>
In-Reply-To: <316005@nixpkgs.nixlore.dev>
References: <316005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316005#issuecomment-2156797795
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably mismatched Qt versions between what protonup-qt is built against and what your system currently has. (Happens with Mesa a lot too) Try updating your system to use a newer version of Nixpkgs, or build protonup-qt with a newer version of Nixpkgs
