From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: use runCommand instead of phases
Date: Sun, 04 Aug 2024 17:44:14 +0000
Message-ID: <296645.c2267617243@nixpkgs.nixlore.dev>
In-Reply-To: <296645@nixpkgs.nixlore.dev>
References: <296645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296645#issuecomment-2267617243
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason not to use runCommandNoCC?

it never was `stdenvNoCC.mkDerivation` before, that is why I assumed to keep it this way... I am fine with both ways. Should I change it?
