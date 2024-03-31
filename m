From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale: add `state` option
Date: Sun, 31 Mar 2024 22:12:32 +0000
Message-ID: <289431.c2028929774@nixpkgs.nixlore.dev>
In-Reply-To: <289431@nixpkgs.nixlore.dev>
References: <289431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289431#issuecomment-2028929774
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now redundant from: https://github.com/NixOS/nixpkgs/pull/291907

Use this:

```
services.tailscale = {
  enable = true;
  extraDaemonFlags = [ "--state=mem:" ];
};
```
