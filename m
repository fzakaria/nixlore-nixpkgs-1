From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/96] haskellPackages: update stackage and hackage
Date: Mon, 18 Dec 2023 17:00:44 +0000
Message-ID: <272097.c1861063305@nixpkgs.nixlore.dev>
In-Reply-To: <272097@nixpkgs.nixlore.dev>
References: <272097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272097#issuecomment-1861063305
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still have breakage in dhall-nix and in termonad to deal with.
* dhall-nix fails because of a too new hnix. I vaguely remember recent hnix changes. Does that mean we need to backpin hnix for dhall-nix?
* @cdepillabout: Any ideas, what to do about termonad?
