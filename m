From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: AssetRipper
Date: Sun, 12 May 2024 16:01:55 +0000
Message-ID: <297634.c2106299837@nixpkgs.nixlore.dev>
In-Reply-To: <297634@nixpkgs.nixlore.dev>
References: <297634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297634#issuecomment-2106299837
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aot can be disabled (as temporary fix, untill https://github.com/NixOS/nixpkgs/pull/306161 or https://github.com/NixOS/nixpkgs/pull/267743 are merged) with

```nix
dotnetFlags = [ "-p:PublishAot=false" ];
```
