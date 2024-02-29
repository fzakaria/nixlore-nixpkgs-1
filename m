From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: move out of x11
Date: Thu, 29 Feb 2024 22:48:48 +0000
Message-ID: <292141.c1972103744@nixpkgs.nixlore.dev>
In-Reply-To: <292141@nixpkgs.nixlore.dev>
References: <292141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292141#issuecomment-1972103744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you add a sentence or two in the commit msg about how are you giving it a justice?

By moving the options from ``services.xserver.desktopManager.plasma6`` to ``services.desktopManager.plasma6``.
