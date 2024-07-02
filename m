From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.keras: 3.4.0 -> 3.4.1
Date: Tue, 02 Jul 2024 10:58:02 +0000
Message-ID: <322747.c2202736693@nixpkgs.nixlore.dev>
In-Reply-To: <322747@nixpkgs.nixlore.dev>
References: <322747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322747#issuecomment-2202736693
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this `keras` update causes regression.

2024-06-27
```
Result of nixpkgs-review pr 322747 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

20 packages marked as broken and skipped:
114 packages built:
```
2024-07-02
```
Result of nixpkgs-review pr 322747 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

20 packages marked as broken and skipped:
94 packages failed to build:
20 packages built:
```
