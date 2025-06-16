From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosMinimal: init - nixos with minimal modules
Date: Mon, 16 Jun 2025 23:56:23 +0000
Message-ID: <401751.c2978503674@nixpkgs.nixlore.dev>
In-Reply-To: <401751@nixpkgs.nixlore.dev>
References: <401751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401751#issuecomment-2978503674
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one of the larger obstacles in creating a minimal module list is the PAM module, which depends on a large number of modules which wouldn't be desirable in a minimal list

i wonder if there is any way we can nerd snipe @Majiir into splitting up the PAM module, like mentioned here:

https://github.com/NixOS/nixpkgs/blob/ee930f9755f58096ac6e8ca94a1887e0534e2d81/nixos/modules/security/pam.nix#L716-L718
