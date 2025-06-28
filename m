From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Sat, 28 Jun 2025 16:40:38 +0000
Message-ID: <419604.c3015711734@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3015711734
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am trying to use this derivation, but the binary is just bun. Each time I run `opencode -h` all I get is bun, `opencode --version`, 1.2.17, which is bun's version.
> 
> 
> 
> Doesn't the opencode project provide the actual project in its releases? Why would they package bun?!

I’ll try to push an update tomorrow to build opencode from source instead of just installing the binaries, so probably this issue should be resolved then.
