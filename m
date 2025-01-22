From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: switch --flake fails on Out of Memory Silently
Date: Wed, 22 Jan 2025 10:44:27 +0000
Message-ID: <375725.c2606892042@nixpkgs.nixlore.dev>
In-Reply-To: <375725@nixpkgs.nixlore.dev>
References: <375725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375725#issuecomment-2606892042
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try `nixos-rebuild-ng` instead and see if you have the same issue? I assume you will get a better error message since `nixos-rebuild-ng` should always report the error code from each step.
