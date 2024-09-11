From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: set vm.overcommit_memory using mkDefault
Date: Wed, 11 Sep 2024 12:45:35 +0000
Message-ID: <340238.c2343572315@nixpkgs.nixlore.dev>
In-Reply-To: <340238@nixpkgs.nixlore.dev>
References: <340238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340238#issuecomment-2343572315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't want to use mkDefault here as that could silently disable the option again.

We probably want to convince https://github.com/NixOS/nixpkgs/blob/1355a0cbfeac61d785b7183c0caaec1f97361b43/nixos/modules/config/sysctl.nix#L4-L12 to treat the same values as the same.

@roberth can you help to achieve that? I am very lost how to do that.
