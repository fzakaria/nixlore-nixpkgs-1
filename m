From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Thu, 25 Jul 2024 18:26:05 +0000
Message-ID: <322593.rc1691950766@nixpkgs.nixlore.dev>
In-Reply-To: <322593.rc1688616717@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.rc1688616717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1691950766
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-neutronclient/default.nix b/pkgs/development/python-modules/python-neutronclient/default.nix
> @@ -0,0 +1,97 @@
> +{ lib

Oops sorry, indeed octaviaclient depends on neutronclient package.
