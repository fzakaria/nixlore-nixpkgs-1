From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-combined: fix eval
Date: Tue, 04 Jun 2024 12:03:42 +0000
Message-ID: <317172.c2147364287@nixpkgs.nixlore.dev>
In-Reply-To: <317172@nixpkgs.nixlore.dev>
References: <317172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317172#issuecomment-2147364287
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently running:

```
nix run ../nix-eval-jobs -- --force-recurse nixos/release-combined.nix
```

Is there a different command for this?
