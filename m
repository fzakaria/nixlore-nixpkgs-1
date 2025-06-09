From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizincide: add desktop file
Date: Mon, 09 Jun 2025 19:48:43 +0000
Message-ID: <413875.c2956832903@nixpkgs.nixlore.dev>
In-Reply-To: <413875@nixpkgs.nixlore.dev>
References: <413875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413875#issuecomment-2956832903
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I forgot that icons where a thing x)

Since I'm not using KDE, I checking using `rofi -show "drun" -show-icons`, and the icon is indeed missing
Only changing the exec/icon name seems not enough, we need to move images to `$out/share/icons` to make it work (similarly to [this](https://github.com/NixOS/nixpkgs/blob/c1b77a2360eed92ca778707f733041daea185050/pkgs/by-name/ob/obsidian/package.nix#L88C1-L92C1))

I'll open a PR soon to fix my mistake
