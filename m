From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't update my system due to a weird bug with `systemd-boot-builder.py`
Date: Wed, 29 May 2024 08:48:38 +0000
Message-ID: <315547.c2136881435@nixpkgs.nixlore.dev>
In-Reply-To: <315547@nixpkgs.nixlore.dev>
References: <315547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315547#issuecomment-2136881435
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if you run `nix-env --list-generations -p /nix/var/nix/profiles/system` directly ?
