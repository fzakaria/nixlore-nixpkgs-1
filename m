From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: PANTSBUILD
Date: Wed, 05 Jun 2024 18:21:29 +0000
Message-ID: <294330.c2150683725@nixpkgs.nixlore.dev>
In-Reply-To: <294330@nixpkgs.nixlore.dev>
References: <294330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294330#issuecomment-2150683725
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build inputs are: `setuptools pex virtualenv filelock six distlib appdirs`  and optionally `debugpy`. The starting point is turning this shell script into nix python package: https://static.pantsbuild.org/setup/pants
