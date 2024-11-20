From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nimf
Date: Wed, 20 Nov 2024 18:18:28 +0000
Message-ID: <357359.c2489265641@nixpkgs.nixlore.dev>
In-Reply-To: <357359@nixpkgs.nixlore.dev>
References: <357359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357359#issuecomment-2489265641
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is on a technical level not really possible right now, since Nimf wants both Qt5 and Qt6 present while they conflict in Nixpkgs. Here's my partial derivation: https://gist.github.com/pluiedev/acc12c97260c72b6f2c8b619e1fd7742
