From: "H3cth0r" <H3cth0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.wrapcco: init at 0.1.3
Date: Sun, 09 Mar 2025 15:21:38 +0000
Message-ID: <385673.c2708912199@nixpkgs.nixlore.dev>
In-Reply-To: <385673@nixpkgs.nixlore.dev>
References: <385673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385673#issuecomment-2708912199
X-GitHub-Login: H3cth0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol 

I believe it would be better for this package to be fetched from PyPI rather than GitHub since releases are made directly to PyPI. This way, the Nix package will always get the officially released version, ensuring better stability and functionality for end users.

Please let me know your thoughts on this approach.
