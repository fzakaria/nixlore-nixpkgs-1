From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Mon, 15 Jan 2024 17:41:17 +0000
Message-ID: <275539.c1892572205@nixpkgs.nixlore.dev>
In-Reply-To: <275539@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#issuecomment-1892572205
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed CI [failing](https://github.com/NixOS/nixpkgs/runs/20359869647) at the last second, now fixed, see commit message. I'll merge once CI passes! Thanks to @Ericson2314 for sticking around to help with this :heart: 

@ofborg build tests.nixpkgs-check-by-name
