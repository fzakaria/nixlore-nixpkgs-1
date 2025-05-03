From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Use valkey package by default
Date: Sat, 03 May 2025 10:11:07 +0000
Message-ID: <315557.c2848553860@nixpkgs.nixlore.dev>
In-Reply-To: <315557@nixpkgs.nixlore.dev>
References: <315557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315557#issuecomment-2848553860
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Rucadi that would make it harder for services which need a redis-like thing to offer a choice between redis or valkey.

If it is not desired to have it in different services, then in my opinion then the "default" should be the one to name the service, so I would prefer to rename redis to valkey and offer a deprecation warning on "redis" to avoid breaking existing configurations.
