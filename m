From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-gui: 0.18.3.2 -> 0.18.3.3
Date: Sat, 06 Apr 2024 19:39:00 +0000
Message-ID: <301678.c2041176126@nixpkgs.nixlore.dev>
In-Reply-To: <301678@nixpkgs.nixlore.dev>
References: <301678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301678#issuecomment-2041176126
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> upstream only changed ci (Dockerfile) and VERSION_REVISION for cmake, If you are concerned about more impact requiring more testing, please revert this PR

Yes, in this case the update is very minor, so it's not a big deal.
Anyway, I've opened a PR in [nixpkgs-update](https://github.com/ryantm/nixpkgs-update/pull/410) to prevent the bot from making more trouble in the future.

> I added a PR for monero-cli: https://github.com/NixOS/nixpkgs/pull/302158

There's a submodule that also needs an update, I've opened https://github.com/NixOS/nixpkgs/pull/302162
