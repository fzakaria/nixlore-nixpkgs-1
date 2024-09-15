From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: It would be nice if `hashedPasswordFile` could be set to a path
Date: Sun, 15 Sep 2024 22:26:26 +0000
Message-ID: <342064.c2351813712@nixpkgs.nixlore.dev>
In-Reply-To: <342064@nixpkgs.nixlore.dev>
References: <342064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342064#issuecomment-2351813712
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not a good idea because the file would end up in the Nix store.
see https://github.com/NixOS/nixpkgs/pull/78640
