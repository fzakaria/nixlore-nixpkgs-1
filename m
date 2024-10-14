From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aquamarine: 0.4.1 -> 0.4.3
Date: Mon, 14 Oct 2024 05:31:43 +0000
Message-ID: <348436.r2365332549@nixpkgs.nixlore.dev>
In-Reply-To: <348436@nixpkgs.nixlore.dev>
References: <348436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348436#pullrequestreview-2365332549
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Successfully built on my machine (x86_64-linux), tried to run nixpkgs-review but it crashes

```
❯ nix build github:trofi/nixpkgs/aquamarine-update#aquamarine
❯ eza --tree result/
result
└── lib
   ├── libaquamarine.so -> libaquamarine.so.3
   ├── libaquamarine.so.0.4.2
   └── libaquamarine.so.3 -> libaquamarine.so.0.4.2
```

Reviewed-by: HeitorAugustoLN <HeitorAugustoLN@users.noreply.github.com>
