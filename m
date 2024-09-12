From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.bittorrent: Fix pkgs scope
Date: Thu, 12 Sep 2024 08:35:58 +0000
Message-ID: <293562.c2345632997@nixpkgs.nixlore.dev>
In-Reply-To: <293562@nixpkgs.nixlore.dev>
References: <293562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293562#issuecomment-2345632997
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can it be removed from line 9?

Not really because the `hello` src is the reference package compared among all clients. It should be the version from the host, not from one of the clients.

Can we merge this PR? It is trivial enough and fixes things.
