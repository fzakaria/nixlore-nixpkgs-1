From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: containerd crashes "failed to recover state: failed to get metadata for stored sandbox"
Date: Sat, 22 Mar 2025 17:58:04 +0000
Message-ID: <391969.c2745388669@nixpkgs.nixlore.dev>
In-Reply-To: <391969@nixpkgs.nixlore.dev>
References: <391969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391969#issuecomment-2745388669
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using the k3s package provided with that PR, but it still seems to have the same issue. Is this because the k3s package in nixpkgs includes its own bundled containerd? https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/k3s/builder.nix#L318-L333

I have my own branch that I've recently rebased from master and am attempting to resolve this issue: https://github.com/heywoodlh/nixpkgs/tree/391969-k3s-containerd-update

I don't understand the relationship between the containerd package in nixpkgs and k3s' bundled containerd so any clarification would be appreciated :smile:
