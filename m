From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Use valkey package by default
Date: Sat, 03 May 2025 09:47:27 +0000
Message-ID: <315557.c2848545671@nixpkgs.nixlore.dev>
In-Reply-To: <315557@nixpkgs.nixlore.dev>
References: <315557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315557#issuecomment-2848545671
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Rucadi that would make it harder for services which need a redis-like thing to offer a choice between redis or valkey.
