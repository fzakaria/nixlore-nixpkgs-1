From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.nextflow: init
Date: Tue, 27 May 2025 07:37:42 +0000
Message-ID: <402358.c2911488129@nixpkgs.nixlore.dev>
In-Reply-To: <402358@nixpkgs.nixlore.dev>
References: <402358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402358#issuecomment-2911488129
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the option 0, because it seems cleaner. However, since `nextflow` is used a lot in development and data analysis, we often required different versions for different projects. If this option is introduced, will we still be able to create development environments with `default.nix` or `flake.nix`? At least, with flakes, we have a pure option, so I think this might work.
