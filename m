From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperwork: unbreak
Date: Sun, 14 Jul 2024 22:16:19 +0000
Message-ID: <327214.rc1677214448@nixpkgs.nixlore.dev>
In-Reply-To: <327214.patch.e9277a608419@nixpkgs.nixlore.dev>
References: <327214@nixpkgs.nixlore.dev> <327214.patch.e9277a608419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327214#discussion_r1677214448
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fabulous/default.nix b/pkgs/development/python-modules/fabulous/default.nix

Can you migrate this to `pyproject = true;` as well?
