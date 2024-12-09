From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian: 1.4.26 -> 1.4.27
Date: Mon, 09 Dec 2024 07:26:36 +0000
Message-ID: <362640.r2487969707@nixpkgs.nixlore.dev>
In-Reply-To: <362640@nixpkgs.nixlore.dev>
References: <362640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362640#pullrequestreview-2487969707
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This needs to update the following files as well:

* `pkgs/development/libraries/xapian/tools/omega/default.nix`
* `pkgs/development/python-modules/xapian/default.nix`

So it cannot really be done in an automated way.
