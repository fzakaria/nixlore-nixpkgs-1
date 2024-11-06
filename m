From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.119.1 -> 1.120.1
Date: Wed, 06 Nov 2024 21:24:47 +0000
Message-ID: <354083.c2460813611@nixpkgs.nixlore.dev>
In-Reply-To: <354083@nixpkgs.nixlore.dev>
References: <354083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354083#issuecomment-2460813611
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/immich-app/immich/pull/13773 added a regular database dump/backup job that utilizes `pg_dumpall` and `gzip`. I assume we need to add these to `PATH` using our existing wrapper.
