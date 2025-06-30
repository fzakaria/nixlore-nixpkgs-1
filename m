From: "debashisbiswas" <debashisbiswas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Mon, 30 Jun 2025 19:27:17 +0000
Message-ID: <419604.c3020444660@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3020444660
X-GitHub-Login: debashisbiswas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> adapting @debashisbiswas derivation in my config I get
> 
> ```
> ❯ opencode --help
> Could not start dynamically linked executable: opencode
> NixOS cannot run dynamically linked executables intended for generic
> linux environments out of the box. For more information, see:
> https://nix.dev/permalink/stub-ld
> ```

Maybe relevant for this discussion: My NixOS system uses `nix-ld`. It looks like @delafthi's config does as well, but I'm not sure what system they're testing on.
