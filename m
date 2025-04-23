From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sudo-rs: add meta.mainProgram
Date: Wed, 23 Apr 2025 22:00:48 +0000
Message-ID: <401168.c2825589593@nixpkgs.nixlore.dev>
In-Reply-To: <401168@nixpkgs.nixlore.dev>
References: <401168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401168#issuecomment-2825589593
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change this line could the be changed into `lib.getExe cfg.package`:

https://github.com/NixOS/nixpkgs/blob/c11863f1e964833214b767f4a369c6e6a7aba141/nixos/modules/security/sudo-rs.nix#L289
