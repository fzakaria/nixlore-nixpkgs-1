From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ols: nightly-2023-11-04 -> nightly-2024-02-09
Date: Sat, 10 Feb 2024 11:53:31 +0000
Message-ID: <287577.r1873620335@nixpkgs.nixlore.dev>
In-Reply-To: <287577@nixpkgs.nixlore.dev>
References: <287577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287577#pullrequestreview-1873620335
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. Modernize the installation:

```sh
install -Dm755 ols -o $out/bin/
```

2. use `inherit (odin.meta) platforms;` instead.
