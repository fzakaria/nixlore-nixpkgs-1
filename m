From: "harry-xm" <harry-xm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numbat: unbreak on darwin
Date: Mon, 30 Dec 2024 02:15:13 +0000
Message-ID: <366999.c2564956728@nixpkgs.nixlore.dev>
In-Reply-To: <366999@nixpkgs.nixlore.dev>
References: <366999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366999#issuecomment-2564956728
X-GitHub-Login: harry-xm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @harry-xm Nix on aarch64-darwin can automatically build x86_64-darwin packages via Rosetta emulation. You need to set the [systems property](https://daiderd.com/nix-darwin/manual/index.html#opt-nix.buildMachines._.systems) in your Nix config, then do a `nix build --option system x86_64-darwin`.

Wow! That sounds like dark magic to me. Tested with Rosetta and the x86_64 binary seems fine.
