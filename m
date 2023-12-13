From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] napi-rs-cli: 2.12.0 -> 2.17.0
Date: Wed, 13 Dec 2023 02:24:08 +0000
Message-ID: <272524.c1853166044@nixpkgs.nixlore.dev>
In-Reply-To: <272524@nixpkgs.nixlore.dev>
References: <272524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272524#issuecomment-1853166044
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`matrix-appservice-slack` build failure looks unrelated and is reproducible on `master` as well:
```
error matrix-appservice-slack@2.1.2: The engine "node" is incompatible with this module. Expected version ">=16 <=18". Got "20.10.0"
error Commands cannot run with an incompatible environment.
```
Everything else looks good.
