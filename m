From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bcc: init at 0.31.0
Date: Wed, 04 Sep 2024 13:00:17 +0000
Message-ID: <339505.r2280121910@nixpkgs.nixlore.dev>
In-Reply-To: <339505@nixpkgs.nixlore.dev>
References: <339505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339505#pullrequestreview-2280121910
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested pkgs.bcc (builds the same thing I had in cache, so it all still works) and `nix -L build --impure  --expr 'with import ./. {}; python3.withPackages(ps: [ ps.bcc ])'` (only tested `import bcc`) -- LGTM

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
