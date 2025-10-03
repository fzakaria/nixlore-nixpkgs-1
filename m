From: "Michal-Atlas" <Michal-Atlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lem: init at 2.2.0
Date: Fri, 03 Oct 2025 19:06:42 +0000
Message-ID: <409769.c3366886372@nixpkgs.nixlore.dev>
In-Reply-To: <409769@nixpkgs.nixlore.dev>
References: <409769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409769#issuecomment-3366886372
X-GitHub-Login: Michal-Atlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought this [functional Lem flake](https://github.com/Michal-Atlas/lem-flake) might interest you. It `nix run`s lem 2.2.0 in SDL2 and Ncurses mode.

Tried to make it as simple as possible, it's honestly a bit hacked together but it works well and you can install extra packages into Lem's environment after the fact since that's required to "install extensions" into it.

Hope it helps, I might have a crack at a nixpkgs version later.
