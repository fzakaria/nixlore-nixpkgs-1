From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest-cli: 10.1.17 -> 10.2.1
Date: Wed, 08 Nov 2023 13:26:29 +0000
Message-ID: <266227.c1801889416@nixpkgs.nixlore.dev>
In-Reply-To: <266227@nixpkgs.nixlore.dev>
References: <266227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266227#issuecomment-1801889416
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 266227` at [754e2c8](https://github.com/NixOS/nixpkgs/commit/754e2c806ff69e7fc5e155c45c5d887c74860000) run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package built successfully:
> Result of `nixpkgs-review pr 266227` at [754e2c8](https://github.com/NixOS/nixpkgs/commit/754e2c806ff69e7fc5e155c45c5d887c74860000) run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package failed to build:
> 1 package built successfully:

At a cursory glance the redisinsight build failures seem to be caused by `registry.yarnpkg` requests timing out rather than being transient from the package update
