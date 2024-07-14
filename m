From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mongodb5 fails building on aarch64 with static_assert(sizeof(decltype(_together)) <= stdx::hardware_constructive_interference_size
Date: Sun, 14 Jul 2024 15:55:09 +0000
Message-ID: <327078.c2227394273@nixpkgs.nixlore.dev>
In-Reply-To: <327078@nixpkgs.nixlore.dev>
References: <327078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327078#issuecomment-2227394273
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream patch was applied to `mongodb-6_0`
https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/nosql/mongodb/6.0.nix#L21

The AUR patch references the same bug report [SERVER-65664](https://jira.mongodb.org/browse/SERVER-65664)
