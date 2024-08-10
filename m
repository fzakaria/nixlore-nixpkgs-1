From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: 0.20.15 -> 1.5.0
Date: Sat, 10 Aug 2024 12:47:04 +0000
Message-ID: <329226.c2281560989@nixpkgs.nixlore.dev>
In-Reply-To: <329226@nixpkgs.nixlore.dev>
References: <329226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329226#issuecomment-2281560989
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean replacing the existing line that has

```
RUSTC_BOOTSTRAP = 1;
```

with 

```
  env = {
    # polars depends on nightly features for SIMD
    RUSTC_BOOTSTRAP = 1;
  };
```

?
