From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-autoshare: init at 1.0.0b6
Date: Wed, 03 Jul 2024 08:39:17 +0000
Message-ID: <310093.rc1663791629@nixpkgs.nixlore.dev>
In-Reply-To: <310093.r2155828705@nixpkgs.nixlore.dev>
References: <310093@nixpkgs.nixlore.dev> <310093.r2155828705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310093#discussion_r1663791629
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/git-autoshare/default.nix b/pkgs/by-name/git-autoshare/default.nix

this path should be `pkgs/by-name/gi/git-autoshare/package.nix`

see the `pkgs/by-name` [README](https://github.com/NixOS/nixpkgs/tree/7d4463cc521c1ea3573769c81143422505a61224/pkgs/by-name#readme)
