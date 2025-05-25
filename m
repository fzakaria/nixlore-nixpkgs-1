From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.132.3 -> 1.133.1
Date: Sun, 25 May 2025 20:18:22 +0000
Message-ID: <409815.c2908059962@nixpkgs.nixlore.dev>
In-Reply-To: <409815@nixpkgs.nixlore.dev>
References: <409815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409815#issuecomment-2908059962
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashed and update geodata hash.

@emmertex I wasn't able to reproduce this issue on my end, it seems.

Is it possible that you have some kind of overlay that causes the failure here? The store path of `immich.web` is `/nix/store/3lgz2j2c6rc0yv2p3sp99p23i8zyzss0-immich-web-1.133.1` for me when I built off this branch
