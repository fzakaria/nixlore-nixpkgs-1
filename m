From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Mon, 24 Feb 2025 02:56:39 +0000
Message-ID: <379534.c2677335330@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#issuecomment-2677335330
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @NixOS/android - I think I've done what I need to in order to make all the packages discoverable in the package search. Let me know if we should have a different approach (they'll all be under androidenv.androidPkgs.all). This supplements the querypackages.sh script.
