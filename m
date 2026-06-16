From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option in nix-ld module to load all libraries installed in the system
Date: Tue, 16 Jun 2026 14:35:48 +0000
Message-ID: <354513.c4719935791@nixpkgs.nixlore.dev>
In-Reply-To: <354513@nixpkgs.nixlore.dev>
References: <354513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354513#issuecomment-4719935791
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so in the meantime I maintain in the wiki a list of nix-ld dependencies that work well for my case https://wiki.nixos.org/w/index.php?title=Nix-ld&wvprov=sticky-header Feel free to modify it (but maybe add it at the end after a clearly visible line, since I may erase it by mistake as I often update it when i see a missing item).

> I repeat: this is NOT about some academic notion of "purity"; this is about the nix-ld module taking the problem that nix solved 20 years ago and bringing it back to NixOS and making the average beginner user even more confused.

Tired of repeating myself. If you think nix-ld is not useful, then how would you run, e.g. pdf4teachers in NixOs without nix-ld? (I tried to package it and failed due to weird java-related errors, so any answer here must involve a full derivation + the time you spent to write it) Or are you a programmer that needs to install thousands of java/javascript dependencies in some projects? Nix-ld allows sooo much flexibility (no need to lose X hours to package each dependency when starting a new project that is not yet worth packaging) that saying that it can solely be replaced with nix packaging is a lie.
