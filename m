From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/speechd: avoid by default on headless systems
Date: Mon, 23 Sep 2024 18:41:47 +0000
Message-ID: <330440.c2369082964@nixpkgs.nixlore.dev>
In-Reply-To: <330440@nixpkgs.nixlore.dev>
References: <330440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330440#issuecomment-2369082964
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason why `services.speechd.enable` defaults to `true` in graphical desktops (at least on unstable)?

NixOS is quite minimal by default, with very few processes running. Setting this option to true results in 4 or 5 new daemons getting spawn when one opens e.g. a web browser.
