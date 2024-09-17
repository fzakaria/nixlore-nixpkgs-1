From: "sestrella" <sestrella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semantic-release: 24.1.0 -> 24.1.1
Date: Tue, 17 Sep 2024 02:21:13 +0000
Message-ID: <341602.r2308128708@nixpkgs.nixlore.dev>
In-Reply-To: <341602@nixpkgs.nixlore.dev>
References: <341602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341602#pullrequestreview-2308128708
X-GitHub-Login: sestrella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works well on `aarch64-darwin`:

```sh
> nix-build -A semantic-release https://github.com/r-ryantm/nixpkgs/archive/01153a9c4ff7d2388254417121bc7384e7ea87f8.tar.gz
> ./result/bin/semantic-release --version
24.1.1
```

Reviewed-by: sestrella <sestrella@users.noreply.github.com>
