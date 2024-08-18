From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerotierone: 1.14.0 -> 1.14.0-unstable-2024-07-31 (fix build against rust 1.80)
Date: Sun, 18 Aug 2024 20:45:56 +0000
Message-ID: <335051.c2295385034@nixpkgs.nixlore.dev>
In-Reply-To: <335051@nixpkgs.nixlore.dev>
References: <335051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335051#issuecomment-2295385034
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/335676 is an alternative without having to touch the `importCargoLock` and eat the world rebuiild, probably a good intermediate solution until then.
