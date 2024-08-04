From: "JeremiahSecrist" <JeremiahSecrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haxe: 4.3.4 -> 4.3.5
Date: Sun, 04 Aug 2024 20:54:16 +0000
Message-ID: <332277.rc1703393543@nixpkgs.nixlore.dev>
In-Reply-To: <332277.patch.e3114589043b@nixpkgs.nixlore.dev>
References: <332277@nixpkgs.nixlore.dev> <332277.patch.e3114589043b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332277#discussion_r1703393543
X-GitHub-Login: JeremiahSecrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix

Oh! Can we move this to `pkgs/by-name/ha`? They changed the repo structure a while back and are gradually migrating everything. I'm not sure if this needs to be a separate PR/Commit, so let's wait for someone else to weigh in.
