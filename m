From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions.nix_2_26: init at 2.26.1
Date: Tue, 18 Feb 2025 15:14:06 +0000
Message-ID: <375856.c2666009897@nixpkgs.nixlore.dev>
In-Reply-To: <375856@nixpkgs.nixlore.dev>
References: <375856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375856#issuecomment-2666009897
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cooking up a solution at https://github.com/NixOS/nix/pull/12503, to keep the expressions harmonized. (Useful when your patches aren't merged _and_ you want to skip forward to a git revision, for example)

When merged and upstreamed:
```nix
nix.appendPatches [ ./foo.patch (fetchpatch2 { ... }) ]
```
