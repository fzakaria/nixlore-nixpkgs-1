From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-web: 0.3.0 -> 0.4.2
Date: Fri, 21 Jun 2024 18:28:00 +0000
Message-ID: <321563.c2183251722@nixpkgs.nixlore.dev>
In-Reply-To: <321563@nixpkgs.nixlore.dev>
References: <321563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321563#issuecomment-2183251722
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not compile on `aarch64-darwin`, perhaps we can remove it from `platforms.unix` until it is fixed?

```
       >   = note: ld: framework not found SystemConfiguration
       >           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > error: could not compile `nix-web` (bin "nix-web") due to 1 previous error
```
