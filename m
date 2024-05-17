From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: add option for driver path
Date: Fri, 17 May 2024 18:00:26 +0000
Message-ID: <312253.r2064000622@nixpkgs.nixlore.dev>
In-Reply-To: <312253@nixpkgs.nixlore.dev>
References: <312253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312253#pullrequestreview-2064000622
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @loicreynier, trying to understand a bit here, since I'm not familiar with WSL myself.

We had a related case at https://github.com/nix-community/NixOS-WSL/issues/433; how is it different from this, does enabling `wsl.useWindowsDriver` work for you? Or is this PR needed even in that case?
