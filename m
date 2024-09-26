From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: fix timeline option types
Date: Thu, 26 Sep 2024 06:57:13 +0000
Message-ID: <327418.c2376087475@nixpkgs.nixlore.dev>
In-Reply-To: <327418@nixpkgs.nixlore.dev>
References: <327418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327418#issuecomment-2376087475
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it is worth to
```
let
  intOrStr = with types; either int str;
in
...
```
Also, maybe `ints.unsigned` might be more suitable here.
