From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix Planify Package using the wrong package version.
Date: Thu, 19 Sep 2024 03:13:13 +0000
Message-ID: <342939.c2359890453@nixpkgs.nixlore.dev>
In-Reply-To: <342939@nixpkgs.nixlore.dev>
References: <342939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342939#issuecomment-2359890453
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running
```sh
nix-build -A planify && ./result/bin/io.github.alainm23.planify
```
will show version 4.11.2 in the about section. You must have installed planify from somewhere else.
