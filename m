From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix search` prints warnings due to deprecated package sets
Date: Fri, 16 May 2025 17:07:54 +0000
Message-ID: <407398.c2887265822@nixpkgs.nixlore.dev>
In-Reply-To: <407398@nixpkgs.nixlore.dev>
References: <407398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407398#issuecomment-2887265822
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, you could probably just call it like this and call it a day:
```ShellSession
$ nix search nixpkgs hello 2>/dev/null
* legacyPackages.x86_64-linux.hello (2.12.1)
  Program that produces a familiar, friendly greeting
[...]
```
