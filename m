From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust.envVars: use wrapped LLD for aarch64 musl
Date: Tue, 23 Jan 2024 15:13:08 +0000
Message-ID: <283239.c1906259032@nixpkgs.nixlore.dev>
In-Reply-To: <283239@nixpkgs.nixlore.dev>
References: <283239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283239#issuecomment-1906259032
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yu-re-ka I realised I needed pkgsBuildTarget for the target linker, so I've had to redo this a bit.  Could you please re-review?
