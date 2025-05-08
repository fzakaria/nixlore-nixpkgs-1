From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Use valkey package by default
Date: Thu, 08 May 2025 15:09:14 +0000
Message-ID: <315557.c2863404936@nixpkgs.nixlore.dev>
In-Reply-To: <315557@nixpkgs.nixlore.dev>
References: <315557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315557#issuecomment-2863404936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure we can rename the service but then we would also kinda need to rename all the enable/configureRedis options. Which could be tricky as most docs probably still refer to Redis and probably most settings/envs we set also refer to redis.

I think just using valkey as a drop-in replacement for redis will be the least confusing here.
