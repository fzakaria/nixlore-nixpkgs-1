From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scion: improve robustness
Date: Wed, 03 Jul 2024 06:01:20 +0000
Message-ID: <324059.r2155503494@nixpkgs.nixlore.dev>
In-Reply-To: <324059@nixpkgs.nixlore.dev>
References: <324059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324059#pullrequestreview-2155503494
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for all the work on this @MatthewCroughan !

I was able to confirm the test passes for me as well:

```
nix build .#nixosTests.scion-freestanding-deployment
```

Reviewed-by: sarcasticadmin <sarcasticadmin@users.noreply.github.com>
