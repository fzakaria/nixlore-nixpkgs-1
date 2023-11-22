From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Wed, 22 Nov 2023 13:40:15 +0000
Message-ID: <268378.c1822791973@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-1822791973
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this should be moved to python-packages/by-name, added to python-packages.nix
> 
> I don't think that'll work:
> 
> https://github.com/NixOS/nixpkgs/blob/1aeb6d1456ba48c8b4753b092966ea62a8682194/pkgs/development/interpreters/python/passthrufun.nix#L28

Can't we use ``buildPythonPackage``?
