From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth: doesn't have the necessary options
Date: Fri, 27 Sep 2024 14:42:21 +0000
Message-ID: <344609.c2379443845@nixpkgs.nixlore.dev>
In-Reply-To: <344609@nixpkgs.nixlore.dev>
References: <344609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344609#issuecomment-2379443845
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use the issue templates next time.

@NixOS/gnome: The `extraConfig` should probably be converted into a structured settings option, but I believe the user is referring to the existence of this line overriding any other `ShowDelay` setting:
https://github.com/NixOS/nixpkgs/blob/30439d93eb8b19861ccbe3e581abf97bdc91b093/nixos/modules/system/boot/plymouth.nix#L50
