From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.1.26 -> 0.1.27
Date: Sun, 03 Mar 2024 21:47:51 +0000
Message-ID: <291748.c1975369944@nixpkgs.nixlore.dev>
In-Reply-To: <291748@nixpkgs.nixlore.dev>
References: <291748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291748#issuecomment-1975369944
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DuckyBlender yes, there's a service, but only on `nixos-unstable` so far. I'm currently creating a backport to stable, but some modifications are necessary, and I haven't had as much free time recently as I'm used to. I'm hopeful that the backport will be ready within a week.

Here are some relevant links that may be helpful:
[information on channels](https://nixos.wiki/wiki/Nix_channels)
[more details](https://discourse.nixos.org/t/differences-between-nix-channels/13998)
[updating channels](https://nixos.org/manual/nixos/stable/index.html#sec-upgrading)
