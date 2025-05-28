From: "sestrella" <sestrella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semantic-release: 24.2.4 -> 24.2.5
Date: Wed, 28 May 2025 02:17:23 +0000
Message-ID: <411309.r2873337878@nixpkgs.nixlore.dev>
In-Reply-To: <411309@nixpkgs.nixlore.dev>
References: <411309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411309#pullrequestreview-2873337878
X-GitHub-Login: sestrella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It works well locally!

```
❯ nix build github:r-ryantm/nixpkgs/b5740d8c2749d65a0263e4dbc3eb6e3450c918fd#semantic-release
❯ ./result/bin/semantic-release --version
24.2.5
```

Reviewed-by: sestrella <sestrella@users.noreply.github.com>
