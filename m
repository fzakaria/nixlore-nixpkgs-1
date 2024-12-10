From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 1.7.5 -> 1.7.8
Date: Tue, 10 Dec 2024 02:34:51 +0000
Message-ID: <363097.r2490716965@nixpkgs.nixlore.dev>
In-Reply-To: <363097@nixpkgs.nixlore.dev>
References: <363097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363097#pullrequestreview-2490716965
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
$ nix-build -A maturin -A uv
/nix/store/71g7w6rfvl51mr5y8qjkbprn09wsid38-maturin-1.7.8
/nix/store/casns9rrvfmkmr2l1wawnlxmji9pijfm-uv-0.5.7
```

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
