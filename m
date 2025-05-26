From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NixOS
Date: Mon, 26 May 2025 22:11:39 +0000
Message-ID: <405651.c2910695548@nixpkgs.nixlore.dev>
In-Reply-To: <405651@nixpkgs.nixlore.dev>
References: <405651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405651#issuecomment-2910695548
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't be closed I think..
 
I have a rule with `ACTION=="add|change", SUBSYSTEMS="*",     ATTRS{type}=="MMC", SUBSYSTEM=="block",             ATTR{queue/scheduler}="kyber",  ATTR{removable}="0"`, which Nix gets angry about because of `SUBSYSTEMS="*"`, however that is perfectly valid `udev` syntax afaik
