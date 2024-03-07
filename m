From: "Net-Mist" <Net-Mist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.clickhouse-cityhash: fix build for python 3.12
Date: Thu, 07 Mar 2024 18:25:27 +0000
Message-ID: <294018.c1984171343@nixpkgs.nixlore.dev>
In-Reply-To: <294018@nixpkgs.nixlore.dev>
References: <294018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294018#issuecomment-1984171343
X-GitHub-Login: Net-Mist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 294018` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python312Packages.clickhouse-driver
- python312Packages.clickhouse-driver.dist

  6 packages built:

- python311Packages.clickhouse-cityhash
- python311Packages.clickhouse-cityhash.dist
- python311Packages.clickhouse-driver
- python311Packages.clickhouse-driver.dist
- python312Packages.clickhouse-cityhash
- python312Packages.clickhouse-cityhash.dist
