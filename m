From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] treewide: fix python packages broken from adding throws in python-aliases.nix
Date: Thu, 03 Apr 2025 15:38:47 +0000
Message-ID: <395785.c2776216078@nixpkgs.nixlore.dev>
In-Reply-To: <395785@nixpkgs.nixlore.dev>
References: <395785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395785#issuecomment-2776216078
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you want me to close https://github.com/NixOS/nixpkgs/pull/395723? It makes little sense to me to keep it open just to remove a `with lib;`, so I can close it and go on with my day.

Edit: maybe I can migrate it to by-name overlay instead, and we can avoid messing with netexec here. I am not particularly fond of moving package calls to `callPackage` while retaining the legacy interface.
