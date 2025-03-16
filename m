From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: replace pg_config with custom script
Date: Sun, 16 Mar 2025 01:11:36 +0000
Message-ID: <388807.c2727107218@nixpkgs.nixlore.dev>
In-Reply-To: <388807@nixpkgs.nixlore.dev>
References: <388807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388807#issuecomment-2727107218
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the listed extensions booted and tested fine on FreeBSD cross compiled, except for pg_byteamagic, which my dev branch predates and I didn't want to cherry-pick.
