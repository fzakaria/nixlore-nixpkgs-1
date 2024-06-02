From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.pydantic: 2.6.3 -> 2.7.2
Date: Sun, 02 Jun 2024 19:21:59 +0000
Message-ID: <316542.rc1623638244@nixpkgs.nixlore.dev>
In-Reply-To: <316542.patch.df2ca8a0e3f7@nixpkgs.nixlore.dev>
References: <316542@nixpkgs.nixlore.dev> <316542.patch.df2ca8a0e3f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316542#discussion_r1623638244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-yaml-0/default.nix b/pkgs/development/python-modules/pydantic-yaml-0/default.nix

I think that file is supposed to stay on 0. We should put the 1.x update into another file next to it.
