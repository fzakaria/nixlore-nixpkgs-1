From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awk-language-server: init at 0.10.6
Date: Sun, 10 Nov 2024 14:05:51 +0000
Message-ID: <269164.c2466749925@nixpkgs.nixlore.dev>
In-Reply-To: <269164@nixpkgs.nixlore.dev>
References: <269164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269164#issuecomment-2466749925
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `update.sh` script from `passthrou.updateScript` still works, I just haven't updated. Regardless, I don't remember why I decided to package it this way vs using `node-packages.nix`. If you believe adding it via `node-packages.nix` has more merits, feel free to close.
