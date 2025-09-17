From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyter-themes: init at 0.20.0
Date: Wed, 17 Sep 2025 12:12:06 +0000
Message-ID: <417866.r3234133382@nixpkgs.nixlore.dev>
In-Reply-To: <417866@nixpkgs.nixlore.dev>
References: <417866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417866#pullrequestreview-3234133382
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works now!

It appears that the only difference other than the fact that python packages can provide modules, is that they have the python version as the prefix to their derivation name:

https://github.com/NixOS/nixpkgs/blob/9946a599e6f313e4060b5adcf6024c566a2e84e8/pkgs/development/interpreters/python/python-packages-base.nix#L46-L58

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
