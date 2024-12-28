From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkmanager: match upstream units Install sections
Date: Sat, 28 Dec 2024 15:24:34 +0000
Message-ID: <368791.r2524756949@nixpkgs.nixlore.dev>
In-Reply-To: <368791@nixpkgs.nixlore.dev>
References: <368791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368791#pullrequestreview-2524756949
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

My testes were successful.

NetworkManager is now started even when nothing `wants` `network-online.target`.

Reviewed-by: DerRockWolf <DerRockWolf@users.noreply.github.com>
