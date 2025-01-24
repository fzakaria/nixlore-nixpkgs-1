From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 3.4.3 -> 3.4.4
Date: Fri, 24 Jan 2025 18:41:14 +0000
Message-ID: <375823.c2613164595@nixpkgs.nixlore.dev>
In-Reply-To: <375823@nixpkgs.nixlore.dev>
References: <375823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375823#issuecomment-2613164595
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (and it doesn't seem related to any update of `knot-*`)

Yep, `nix-build . -A pkgs.knot-resolver --check` fails for me on master
