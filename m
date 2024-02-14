From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.18.21 -> 9.18.24
Date: Wed, 14 Feb 2024 00:32:36 +0000
Message-ID: <288662.c1942904687@nixpkgs.nixlore.dev>
In-Reply-To: <288662@nixpkgs.nixlore.dev>
References: <288662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288662#issuecomment-1942904687
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another test timing out for me on darwin, needing

```
sed -i '/^ISC_TEST_ENTRY(tcpdns_recv_one/d' tests/isc/netmgr_test.c
```

in `preCheck`.

(with that `nixpkgs-review` is happy on macos 12 x86_64)
