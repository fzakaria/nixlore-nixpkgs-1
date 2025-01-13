From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qwerty-fr can't be used as kb_layout in hyprland
Date: Mon, 13 Jan 2025 17:23:31 +0000
Message-ID: <372753.c2587729830@nixpkgs.nixlore.dev>
In-Reply-To: <372753@nixpkgs.nixlore.dev>
References: <372753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372753#issuecomment-2587729830
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seem to be definitely a bug with the package.
When adding the files in `~/.config/xkb` (https://github.com/qwerty-fr/qwerty-fr/issues/49#issuecomment-1405254634), I could get qwerty-fr discovered
