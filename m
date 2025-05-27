From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.nextflow: init
Date: Tue, 27 May 2025 08:42:30 +0000
Message-ID: <402358.c2911683622@nixpkgs.nixlore.dev>
In-Reply-To: <402358@nixpkgs.nixlore.dev>
References: <402358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402358#issuecomment-2911683622
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, to summarise option 0:

1. I can install `nextflow` with `programs.nextflow` in `configuration.nix`
2. At the same time, I can create 3 different development environments, each with its own version of `nextflow`, but only if I use `services.envfs.enable = true;`?
