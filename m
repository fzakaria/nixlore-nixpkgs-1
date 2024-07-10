From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_5.llvm: python 3.12 fix
Date: Wed, 10 Jul 2024 23:37:39 +0000
Message-ID: <326124.c2221709983@nixpkgs.nixlore.dev>
In-Reply-To: <326124@nixpkgs.nixlore.dev>
References: <326124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326124#issuecomment-2221709983
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 326124` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 27 packages marked as broken and skipped:
> 1 package failed to build:
> 94 packages built:

Thanks, I kept seeing a memory leak that ballooned my ram until my computer froze when trying to nixpkgs-review...
