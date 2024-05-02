From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: flutter/dart: add android as `flutterTargetPlatform`
Date: Thu, 02 May 2024 13:02:30 +0000
Message-ID: <307983.c2090449282@nixpkgs.nixlore.dev>
In-Reply-To: <307983@nixpkgs.nixlore.dev>
References: <307983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307983#issuecomment-2090449282
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are on linux x86_64, right?

This is the exact flake.nix I'm using: https://gist.github.com/FlafyDev/61fa569a4675d04b295a3744b4cfb25b

I've locked the inputs.
It works for me on linux x86_64.

Do we get the same drv file?
```
❯ nix eval .#devShells.x86_64-linux.default.drvPath
"/nix/store/8m980g85q7y34ikly2krcwyv8w71602z-nix-shell.drv"
```

And can you build it?
```
❯ nix build .#devShells.x86_64-linux.default && realpath result
/nix/store/lbyfk2znsyls88d6fyylc3icffcf1jph-nix-shell
```
