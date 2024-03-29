From: "eflanagan0" <eflanagan0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: teck-programmer
Date: Fri, 29 Mar 2024 12:45:19 +0000
Message-ID: <292529.c2027193635@nixpkgs.nixlore.dev>
In-Reply-To: <292529@nixpkgs.nixlore.dev>
References: <292529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292529#issuecomment-2027193635
X-GitHub-Login: eflanagan0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious about the build failure as I've recently packaged native node.js packages.

I'm able to reproduce with:
```
nix build ./#nodePackages.teck-programmer
```
