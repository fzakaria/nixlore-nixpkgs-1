From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Linux kernels 2024-09-01
Date: Tue, 03 Sep 2024 00:43:29 +0000
Message-ID: <338784.c2325420193@nixpkgs.nixlore.dev>
In-Reply-To: <338784@nixpkgs.nixlore.dev>
References: <338784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338784#issuecomment-2325420193
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after this PR

```
zfs.latestCompatibleLinuxPackages.kernel
«derivation /nix/store/01gqwhlw2m1p1rwq6qkahd6vrhdg9vpc-linux-rt-6.6.48-rt40.drv»
```

for some reason switched to `rt` kernel
