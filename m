From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildComposerProject` makes derivations with infinite recursion, hangs interpreter
Date: Thu, 21 Mar 2024 08:30:45 +0000
Message-ID: <277285.c2011629055@nixpkgs.nixlore.dev>
In-Reply-To: <277285@nixpkgs.nixlore.dev>
References: <277285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277285#issuecomment-2011629055
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected down to

commit dd770cc211b9de60c5c6bb116f0b01d608661889
Date:   Sun Jun 5 13:51:57 2022 +0200
`stdenv/adapters.nix: Fix for overlay style arguments`
