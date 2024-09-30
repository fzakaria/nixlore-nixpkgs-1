From: "Talia-12" <Talia-12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Nu Plugins
Date: Mon, 30 Sep 2024 07:42:16 +0000
Message-ID: <345441.c2382348196@nixpkgs.nixlore.dev>
In-Reply-To: <345441@nixpkgs.nixlore.dev>
References: <345441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345441#issuecomment-2382348196
X-GitHub-Login: Talia-12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference between the version of nu that upstream depends on and 0.97.1 was sufficiently small that updating the toml and lock with nix is all that was required to get it working for me, although if you'd prefer I fork upstream and fix the nushell version in the fork I'm happy to do that
