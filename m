From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.qtile: 0.29.0 -> 0.31.0 and python313Packages.qtile-extras: 0.29.0 -> 0.31.0
Date: Sun, 11 May 2025 12:38:23 +0000
Message-ID: <371737.c2869830346@nixpkgs.nixlore.dev>
In-Reply-To: <371737@nixpkgs.nixlore.dev>
References: <371737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371737#issuecomment-2869830346
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh I don't really think that applies to this PR. These bumps don't break anything in nixpkgs, but there is a minor "breaking change" that changes the behavior of two commands of the spiral layout a bit. The other breaking change from the changelog is the switch to `dbus-fast`, which is handled in this PR.
