From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_29: 1.29.1+k3s2 -> 1.29.2+k3s1
Date: Fri, 08 Mar 2024 19:00:02 +0000
Message-ID: <292953.r1925647037@nixpkgs.nixlore.dev>
In-Reply-To: <292953@nixpkgs.nixlore.dev>
References: <292953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292953#pullrequestreview-1925647037
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, built/tested on x86_64,

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/292953

1 package built:
k3s_1_29
```

Tests ran:

```
nix build '.#k3s_1_29.tests.single-node'
nix build '.#k3s_1_29.tests.multi-node'
```

Reviewed-by: wrmilling <wrmilling@users.noreply.github.com>
