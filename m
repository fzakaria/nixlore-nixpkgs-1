From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt: move to pkgs/by-name
Date: Sun, 05 May 2024 13:29:57 +0000
Message-ID: <309074.c2094811148@nixpkgs.nixlore.dev>
In-Reply-To: <309074@nixpkgs.nixlore.dev>
References: <309074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309074#issuecomment-2094811148
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The requirement is that: For all `pkgs/by-name/<name>`, `pkgs.<name>` has to be `pkgs.callPackage pkgs/by-name/<name> { ... }`. `nextpnrWithGui` can be defined like that only because `pkgs/by-name/nextpnrWithGui` doesn't exist :)
