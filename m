From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Wed, 23 Apr 2025 15:14:25 +0000
Message-ID: <400649.c2824653721@nixpkgs.nixlore.dev>
In-Reply-To: <400649@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#issuecomment-2824653721
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The arguments should of course be interspersed. `--add-flag a --add-flags 'b c' --add-flag d` should result in `a b c d`. `local -n` works just fine with arrays. Don't use `eval`.
