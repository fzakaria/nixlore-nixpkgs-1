From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: icu4c
Date: Sun, 10 Nov 2024 12:59:54 +0000
Message-ID: <354871.c2466726156@nixpkgs.nixlore.dev>
In-Reply-To: <354871@nixpkgs.nixlore.dev>
References: <354871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354871#issuecomment-2466726156
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the build is still available in your nix store, try: `nix log /nix/store/s1vpwxiq14jzfli5q894d79nkyj94sak-icu4c-74.2.drv`
Not sure how you'd get `config.log` now that you've changed the release. As long as your system is on `unstable` using `--keep-failed` would allow you to keep the build directories from failed derivations for inspection.
