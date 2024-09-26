From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejson: 1.3.3 -> 1.5.2
Date: Thu, 26 Sep 2024 01:44:56 +0000
Message-ID: <341139.r2329824591@nixpkgs.nixlore.dev>
In-Reply-To: <341139@nixpkgs.nixlore.dev>
References: <341139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341139#pullrequestreview-2329824591
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You've got a couple of extra arguments at the top now that you've removed the need for them. While you're at it, may as well `nix run .#nixfmt-rfc-style -- -s pkgs/development/tools/ejson/default.nix` since everything is going to get formatted sooner or later.
