From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Sun, 22 Jun 2025 19:44:10 +0000
Message-ID: <418925.rc2160452550@nixpkgs.nixlore.dev>
In-Reply-To: <418925.rc2160420339@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev> <418925.rc2160420339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#discussion_r2160452550
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyliblo3/default.nix b/pkgs/development/python-modules/pyliblo3/default.nix

You can set `checkPhase` manually if `unittestCheckHook` or `pytestCheckHook` doesn't work.
