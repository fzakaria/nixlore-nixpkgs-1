From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] marytts: init at 5.2.1-unstable-2024-10-09, nixos/marytts: init
Date: Wed, 30 Oct 2024 21:32:00 +0000
Message-ID: <351933.c2448441023@nixpkgs.nixlore.dev>
In-Reply-To: <351933@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933#issuecomment-2448441023
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added module & corresponding test — ready to review. ~~Should I also add an entry to the release notes? I probably should TBH~~

Question about organization: should this belong in `nixos/modules/services/accessibility` or `nixos/modules/services/audio`? The former makes more sense to me, however, the only other TTS module I could find lives in the latter...
