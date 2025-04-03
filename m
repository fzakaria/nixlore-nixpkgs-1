From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyssim: modernize
Date: Thu, 03 Apr 2025 23:24:45 +0000
Message-ID: <395720.c2777199136@nixpkgs.nixlore.dev>
In-Reply-To: <395720@nixpkgs.nixlore.dev>
References: <395720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395720#issuecomment-2777199136
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could also move to pkgs/by-name, since this is only an application (?)

I would advise against it since we would lose the ability to use this package inside python development tools of nixpkgs as a python package. I personally use it in some of my scripts.

I have a question. What is the advantage of keeping a cli python package in `pkgs/by-name/` folder over keeping it in `pkgs/development/python-modules/` folder? Is it so that the hydra wouldnt try to build&cache multiple versions like `python312Packages.pyssim` and `python313Packages.pyssim`?
