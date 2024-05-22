From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicator-display: init & add to Lomiri
Date: Wed, 22 May 2024 15:07:01 +0000
Message-ID: <305516.c2125039168@nixpkgs.nixlore.dev>
In-Reply-To: <305516@nixpkgs.nixlore.dev>
References: <305516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305516#issuecomment-2125039168
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, tests fail because `lomiri.telephony-service` is failing again. Builds fine locally, so maybe more flakiness:

https://github.com/NixOS/nixpkgs/blob/2db5894f3504741b1ca909b46a1afee29bd412c3/pkgs/desktops/lomiri/services/telephony-service/default.nix#L130-L140

@ofborg build ayatana-indicator-display ayatana-indicator-display.passthru.tests
