From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 07 Oct 2024 21:52:21 +0000
Message-ID: <326623.c2397982719@nixpkgs.nixlore.dev>
In-Reply-To: <326623@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#issuecomment-2397982719
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @bobvanderlinden! Yup, this version is (almost) ready for use with the exception of me awaiting for the patches to be merged to upstream so that I can reference them in the package for further removal (once the patches are available in a fresh release).
I've just pushed the fresh commits fixing some previously mentioned issues.
By the way, it is now `v23` thus no more `_dev` suffix uncertainty.

Side note (mostly for me) the latest `v22_dev` commit was: d2456c816ff810b21005aa499632b2d258795641

By the way, @KFearsoff is no longer the maintainer of the package, though it is worth giving him credit for the initial packaging and the thorough review of this PR!
