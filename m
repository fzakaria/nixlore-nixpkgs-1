From: "sestrella" <sestrella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semantic-release: 24.2.5 -> 24.2.7
Date: Mon, 30 Jun 2025 14:57:42 +0000
Message-ID: <421091.r2971570754@nixpkgs.nixlore.dev>
In-Reply-To: <421091@nixpkgs.nixlore.dev>
References: <421091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421091#pullrequestreview-2971570754
X-GitHub-Login: sestrella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Locally, it works fine:

```sh
❯ nix build github:r-ryantm/nixpkgs/4e3861985f73afd0c2828b649c946e2bb7b87651#semantic-release
❯ ./result/bin/semantic-release --version
24.2.6
```

Reviewed-by: sestrella <sestrella@users.noreply.github.com>
