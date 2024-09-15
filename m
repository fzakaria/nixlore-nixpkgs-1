From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Faster SquashFS decompression of Nix Store
Date: Sun, 15 Sep 2024 17:38:57 +0000
Message-ID: <341149.c2351693499@nixpkgs.nixlore.dev>
In-Reply-To: <341149@nixpkgs.nixlore.dev>
References: <341149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341149#issuecomment-2351693499
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this make the output dependant upon the amount of threads of the build host?

No, this does not change how the SquashFS filesystem is created at all. The `threads=multi` is just a runtime mount option.
