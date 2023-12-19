From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/96] haskellPackages: update stackage and hackage
Date: Tue, 19 Dec 2023 02:57:48 +0000
Message-ID: <272097.c1862026457@nixpkgs.nixlore.dev>
In-Reply-To: <272097@nixpkgs.nixlore.dev>
References: <272097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272097#issuecomment-1862026457
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn I haven't gotten around to fixing termonad yet.  It should be transitively broken because of `gi-vte`.

How about marking `gi-vte` broken, and then termonad should be automatically marked transitively broken?
