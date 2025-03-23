From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ynetd: add nixos module
Date: Sun, 23 Mar 2025 04:33:59 +0000
Message-ID: <391184.r2708440893@nixpkgs.nixlore.dev>
In-Reply-To: <391184@nixpkgs.nixlore.dev>
References: <391184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391184#pullrequestreview-2708440893
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

avoid using `with` at the top of modules, [per nix docs](https://nix.dev/guides/best-practices.html#with-scopes)
