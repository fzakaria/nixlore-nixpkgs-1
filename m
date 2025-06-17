From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: confusing warning with `--use-remote-sudo` -> `--sudo` transition
Date: Tue, 17 Jun 2025 18:04:20 +0000
Message-ID: <417609.c2981327326@nixpkgs.nixlore.dev>
In-Reply-To: <417609@nixpkgs.nixlore.dev>
References: <417609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417609#issuecomment-2981327326
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will merge https://github.com/NixOS/nixpkgs/pull/416616 soon that should fix this particular case by adding `--sudo` to `nixos-rebuild`. I don't think any other deprecations in `nixos-rebuild` should cause the same confusion (there is also `--fast` that was deprecated in favor of `--no-reexec`, but in this particular case we wouldn't re-exec anyway so the warning wouldn't show).
