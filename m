From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] speechd: introduce minimal variant, use it everywhere, inject big variant impurely
Date: Thu, 12 Dec 2024 12:38:37 +0000
Message-ID: <329658.c2538792420@nixpkgs.nixlore.dev>
In-Reply-To: <329658@nixpkgs.nixlore.dev>
References: <329658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329658#issuecomment-2538792420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You get rid of it with:

```nix
services.orca.enable = false;
services.speechd.enable = false;
```
