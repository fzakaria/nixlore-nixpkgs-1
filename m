From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.pydantic: 2.6.3 -> 2.7.2
Date: Wed, 19 Jun 2024 01:38:09 +0000
Message-ID: <316542.rc1645281114@nixpkgs.nixlore.dev>
In-Reply-To: <316542.rc1623638244@nixpkgs.nixlore.dev>
References: <316542@nixpkgs.nixlore.dev> <316542.rc1623638244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316542#discussion_r1645281114
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-yaml-0/default.nix b/pkgs/development/python-modules/pydantic-yaml-0/default.nix

Then it should have been `pydantic-yaml_0` to make sure that it can't be mistaken as part of the normalized name.
