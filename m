From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkclean: 0.8.10 -> 0.9.0
Date: Sat, 10 May 2025 10:30:12 +0000
Message-ID: <405439.r2830714850@nixpkgs.nixlore.dev>
In-Reply-To: <405439@nixpkgs.nixlore.dev>
References: <405439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405439#pullrequestreview-2830714850
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm, builds on x86_64-linux and resulting binary seems to work (did a quick test).

Update also fixes a [hydra failure](https://hydra.nixos.org/build/296364242) relevant for the current [ZHF](https://github.com/NixOS/nixpkgs/issues/403336)

Reviewed-by: PhiliPdB <PhiliPdB@users.noreply.github.com>
