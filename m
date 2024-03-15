From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Flutter's reference to the `arch` binary on macOS
Date: Fri, 15 Mar 2024 12:07:22 +0000
Message-ID: <295650.c1999522898@nixpkgs.nixlore.dev>
In-Reply-To: <295650@nixpkgs.nixlore.dev>
References: <295650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295650#issuecomment-1999522898
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, how can this work? `stdenv.hostPlatform.darwinArch` is just a string that evaluates to either `"x86_64"` or `"arm64"`, i.e. the result of `$(/usr/bin/arch)`, not the binary itself.
