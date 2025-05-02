From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Use valkey package by default
Date: Fri, 02 May 2025 23:35:18 +0000
Message-ID: <315557.c2848276841@nixpkgs.nixlore.dev>
In-Reply-To: <315557@nixpkgs.nixlore.dev>
References: <315557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315557#issuecomment-2848276841
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just services/redis and services/valkey? It's clear and non-confusing, for example, Arch is discontinuing redis but not making you install "valkey" when you mean "redis", you have to just install valkey.

For me, if it's decided "redis bad redis gone", deprecate the redis service and mark it for deletion, while creating a new valkey service. However, I would just leave them to coexist.
