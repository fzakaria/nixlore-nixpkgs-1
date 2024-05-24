From: "jdev082" <jdev082@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junest: init at 7.4.8
Date: Fri, 24 May 2024 21:22:47 +0000
Message-ID: <306644.c2130381227@nixpkgs.nixlore.dev>
In-Reply-To: <306644@nixpkgs.nixlore.dev>
References: <306644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306644#issuecomment-2130381227
X-GitHub-Login: jdev082
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i get eval error during nixpkgs review
> 
> ```
> nix log /nix/store/wc345ipf7gfhk7y04blyf7sx4isx9hl4-junest-7.4.8.drv
> warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/wc345ipf7gfhk7y04blyf7sx4isx9hl4-junest-7.4.8.drv^*'
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> Running phase: unpackPhase
> unpacking source archive /nix/store/yrix7jhz9ni8rb2sfvm3phg39qj507m7-source
> source root is source
> @nix { "action": "setPhase", "phase": "patchPhase" }
> Running phase: patchPhase
> @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { "action": "setPhase", "phase": "configurePhase" }
> Running phase: configurePhase
> no configure script, doing nothing
> @nix { "action": "setPhase", "phase": "installPhase" }
> Running phase: installPhase
> /nix/store/rg6agzlb4gcl4w2126m16qm4mgr8jgi6-stdenv-linux/setup: eval: line 1583: syntax error near unexpected token `
> ```

fixed!
