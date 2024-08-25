From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RNS python package does not recognize dependencies
Date: Sun, 25 Aug 2024 16:24:49 +0000
Message-ID: <336766.c2308914003@nixpkgs.nixlore.dev>
In-Reply-To: <336766@nixpkgs.nixlore.dev>
References: <336766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336766#issuecomment-2308914003
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sent a PR here: https://github.com/NixOS/nixpkgs/pull/337285 do you wanna test it out? You can build it locally by pulling down this PR and running this in the root of nixpkgs directory:
```
$ nix-build -A python3Packages.rns
```
