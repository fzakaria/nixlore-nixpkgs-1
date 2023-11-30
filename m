From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] default-gcc-version: 12 -> 13 if !isDarwin && !isAarch64
Date: Thu, 30 Nov 2023 23:10:34 +0000
Message-ID: <268097.c1834701207@nixpkgs.nixlore.dev>
In-Reply-To: <268097@nixpkgs.nixlore.dev>
References: <268097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268097#issuecomment-1834701207
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI is failing because of `nix-2.3.17`:

```
    hashDerivationModulo appears broken, got /foo/q2ivlzbvpm92vrnbrpjvmj7s7ijd559c-dependencies.drv
```
