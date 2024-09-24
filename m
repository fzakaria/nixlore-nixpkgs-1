From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Tue, 24 Sep 2024 19:54:04 +0000
Message-ID: <333545.c2372247161@nixpkgs.nixlore.dev>
In-Reply-To: <333545@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#issuecomment-2372247161
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We managed to package third-party apps in #328634
> 
> So you can add your derivation into `pkgs/servers/nextcloud/packages/thirdparty.nix`


Rebased on that. This app is not really third-party however.

Unfortunately, I'm still unable to get the tfjs stuff to compile under nix as this thing seems to insist on downloading stuff. So I'm still stuck on:

>  Could not load libtensorflow in Node.js. You can try to manually install libtensorflow or run in WASM mode. 


If anyone knows how to fix it, that would be much appreciated.
