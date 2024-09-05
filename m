From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prl-tools: init Rosetta support
Date: Thu, 05 Sep 2024 00:27:20 +0000
Message-ID: <334661.c2330370785@nixpkgs.nixlore.dev>
In-Reply-To: <334661@nixpkgs.nixlore.dev>
References: <334661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334661#issuecomment-2330370785
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess instead of the go program I could have done this (which also works):

```
$ nix run nixpkgs#legacyPackages.x86_64-linux.hello
Hello, world!
```
