From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fcgiwrap: require explicit owner for UNIX sockets
Date: Fri, 19 Jul 2024 00:55:46 +0000
Message-ID: <326315.r2187108644@nixpkgs.nixlore.dev>
In-Reply-To: <326315@nixpkgs.nixlore.dev>
References: <326315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326315#pullrequestreview-2187108644
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We could discuss many solutions for the verboseness, like defaulting the socket owner owner to nginx, or even introducing `services.fcgiwrap.defaultOwner`, but that can be done in a separate thing.

Reviewed-by: bendlas <bendlas@users.noreply.github.com>
