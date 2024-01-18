From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elf2nucleus: init at 0.1.0
Date: Thu, 18 Jan 2024 22:32:12 +0000
Message-ID: <279447.r1830662494@nixpkgs.nixlore.dev>
In-Reply-To: <279447@nixpkgs.nixlore.dev>
References: <279447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279447#pullrequestreview-1830662494
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good. the package needs to be migrated into the [by-name](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) hierarchy -- note, once moving the nix file needs to be named `package.nix` not default.nix.

revert the change in `all-packages.nix` and then this should be good to merge.
