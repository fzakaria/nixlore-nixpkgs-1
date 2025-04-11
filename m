From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/mongodb: support replica set at auth-setup time
Date: Fri, 11 Apr 2025 09:41:54 +0000
Message-ID: <397900.c2796383789@nixpkgs.nixlore.dev>
In-Reply-To: <397900@nixpkgs.nixlore.dev>
References: <397900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397900#issuecomment-2796383789
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tested this locally using

```
NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#legacyPackages.x86_64-linux.nixosTests.mongodb-ce
```
