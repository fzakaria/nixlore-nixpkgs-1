From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm-16.0.6
Date: Wed, 07 Feb 2024 19:14:53 +0000
Message-ID: <284056.c1932705269@nixpkgs.nixlore.dev>
In-Reply-To: <284056@nixpkgs.nixlore.dev>
References: <284056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284056#issuecomment-1932705269
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does, yes. At least AFAICT?
[This should be llvm 16 for aarch64-darwin](https://hydra.nixos.org/build/247527249)

This interaction between a test run and antivirus software would be pretty unfortunate. I wonder if upstream would be more amenable to finding a workaround?
Could they maybe unlink the file and pass it in by FD instead or something? To at least minimize the odds of another process getting a hold of it?
