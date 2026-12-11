From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-linguist: fix reproducibility
Date: Fri, 11 Dec 2026 21:59:37 +0000
Message-ID: <600577.r6307279806@nixpkgs.nixlore.dev>
In-Reply-To: <600577@nixpkgs.nixlore.dev>
References: <600577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600577#pullrequestreview-6307279806
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
error: derivation '/nix/store/7d0pyhn5zfqkfypj8ssfc6nfqyh3jgmv-github-linguist-9.7.0.drv' may not be deterministic: output "/nix/store/jcd5j2bd2daqla9vd73pdg5djbdy7rww-github-linguist-9.7.0" differs from "/nix/store/jcd5j2bd2daqla9vd73pdg5djbdy7rww-github-linguist-9.7.0.check"
```

`samples_data.rb` is still not reproducible
