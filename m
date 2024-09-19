From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_jit.pkgs.postgis: fix build on darwin
Date: Thu, 19 Sep 2024 13:06:50 +0000
Message-ID: <342369.c2360938188@nixpkgs.nixlore.dev>
In-Reply-To: <342369@nixpkgs.nixlore.dev>
References: <342369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342369#issuecomment-2360938188
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's the out hash though, not the `.drv` hash.

Ah, right. I have the same drv hash.

> or a Nix 2.24 problem.

I have:

```
% nix --version
nix (Nix) 2.23.3
```

So that could be.
