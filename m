From: "emacsomancer" <emacsomancer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal desktop missing emojis...
Date: Mon, 10 Feb 2025 07:00:26 +0000
Message-ID: <364993.c2647104433@nixpkgs.nixlore.dev>
In-Reply-To: <364993@nixpkgs.nixlore.dev>
References: <364993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364993#issuecomment-2647104433
X-GitHub-Login: emacsomancer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On non-Nix/foreign distro, installing Nix locales [see [the Nix page on locales](https://nixos.wiki/wiki/Locales)] and then running Signal with `env LOCALE_ARCHIVE=$(nix-env --installed --no-name --out-path --query glibc-locales)/lib/locale/locale-archive signal-messenger` seems to fix the emoji issue for me.

The in-app (non-emoji) font still seems a bit messed up - kerning is off or something, and I'm not sure why.
