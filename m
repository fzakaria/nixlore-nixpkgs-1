From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-23.05] libgit2, http-parser: Fix Windows Build
Date: Fri, 24 Nov 2023 03:40:41 +0000
Message-ID: <269329.c1825111628@nixpkgs.nixlore.dev>
In-Reply-To: <269329@nixpkgs.nixlore.dev>
References: <269329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269329#issuecomment-1825111628
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I am inclined to do this backport because Nix is currently on 23.05 and upgrading to a new version has unfortunately been a real PITA before. These changes are so I hopefully land the beginnings of a windows port soon.
