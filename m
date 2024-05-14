From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: 6.7.3329.17 -> 6.7.3329.27
Date: Tue, 14 May 2024 10:26:57 +0000
Message-ID: <311061.c2109839991@nixpkgs.nixlore.dev>
In-Reply-To: <311061@nixpkgs.nixlore.dev>
References: <311061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311061#issuecomment-2109839991
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this update locally using 

```
NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:r-ryantm/nixpkgs/0fd5388266182ba3682bb760a595720c1fbb6dbf#vivaldi && ./result/bin/vivaldi
```

it at least starts fine!
