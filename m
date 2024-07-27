From: "coastalwhite" <coastalwhite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Sat, 27 Jul 2024 09:00:46 +0000
Message-ID: <329496.c2254082900@nixpkgs.nixlore.dev>
In-Reply-To: <329496@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#issuecomment-2254082900
X-GitHub-Login: coastalwhite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want an example on how that is done, you can take a look here.

<https://github.com/NullCub3/lemurs/blob/nixosmodule-dev/nix/lemurs-module.nix>

They use the existing `sessionData` to set both the `xsessions` and `waylandSessions` in the config.
