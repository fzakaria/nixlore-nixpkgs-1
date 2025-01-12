From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] weblate: 5.8.3 -> 5.9.2 and fix
Date: Sun, 12 Jan 2025 06:52:09 +0000
Message-ID: <369307.c2585612948@nixpkgs.nixlore.dev>
In-Reply-To: <369307@nixpkgs.nixlore.dev>
References: <369307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369307#issuecomment-2585612948
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Asking as a person not super familiar with python packaging, is using the GitHub source generally preferred over Pypi tarballs? I always figured it would be the other way round.

Yeah, we prefer to use the GitHub source since it reduces the risk of source code swapping and makes it easier to see the differences.
Also, the tarballs uploaded to PyPI sometimes do not include tests.
