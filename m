From: "hauskens" <hauskens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: support `doas`
Date: Thu, 19 Dec 2024 13:14:17 +0000
Message-ID: <366527.c2553898885@nixpkgs.nixlore.dev>
In-Reply-To: <366527@nixpkgs.nixlore.dev>
References: <366527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366527#issuecomment-2553898885
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada 
FYI, Similar issue can be found on the new `nixos-rebuild-ng` package:
```
nixos-rebuild-ng test --flake .# --sudo                                 
building the system configuration...
[Errno 2] No such file or directory: 'sudo'
```
