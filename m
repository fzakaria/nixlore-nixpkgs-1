From: "mackereldev" <mackereldev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdragon-docker: init at 12.0.4
Date: Sun, 02 Mar 2025 07:02:59 +0000
Message-ID: <386309.c2692592246@nixpkgs.nixlore.dev>
In-Reply-To: <386309@nixpkgs.nixlore.dev>
References: <386309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386309#issuecomment-2692592246
X-GitHub-Login: mackereldev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does this work by default without nix (both nix nixos) for the same version of libdragon-docker, on a normal linux?

I haven't tested this just yet. I'll set up a WSL Debian instance to run control tests without Nix using the pre-compiled binary, and then test it with Nix installed using this package.
