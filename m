From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamspeak6-client: fix some audio issues
Date: Wed, 12 Feb 2025 10:11:55 +0000
Message-ID: <381111.c2653263150@nixpkgs.nixlore.dev>
In-Reply-To: <381111@nixpkgs.nixlore.dev>
References: <381111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381111#issuecomment-2653263150
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be better to try [nixos.org/manual/nixpkgs/unstable#setup-hook-autopatchelfhook](https://nixos.org/manual/nixpkgs/unstable/#setup-hook-autopatchelfhook)

There's `autoPatchelfHook` in `nativeBuildInputs`, should it be somewhere else for it to check `$out/share/teamspeak6-client/TeamSpeak` binary?

https://github.com/NixOS/nixpkgs/blob/11e90f604a4ce2cd003b6dfa392953a033b9ae1f/pkgs/by-name/te/teamspeak6-client/package.nix#L67
