From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_[14-17].lldb: fix build with clang-19
Date: Thu, 16 Jan 2025 04:15:35 +0000
Message-ID: <373938.c2594442674@nixpkgs.nixlore.dev>
In-Reply-To: <373938@nixpkgs.nixlore.dev>
References: <373938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373938#issuecomment-2594442674
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 373938`

I think this happens due to using an old `nixpkgs-review`.  the one in `shell.nix`  version 2.x something doesn't seem to work but `nixpkgs-review --version` -> `nixpkgs-review 3.0.1` does work.
