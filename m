From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Fri, 26 Jan 2024 14:43:32 +0000
Message-ID: <282912.c1912178312@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-1912178312
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie I can reproduce test failures in pytest-django on aarch64-darwin by running just
`nix build .#python3.pkgs.pytest-django`. So it seems pytest-django is broken on aarch64-darwin on master. The failing ofborg test on aarch64-linux seems to suggest it's broken there as well which makes my curios why that is.
Anyway, that looks a separate issue to file & debug.
