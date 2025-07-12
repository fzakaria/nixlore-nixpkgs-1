From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: introduce settings and secrets
Date: Sat, 12 Jul 2025 20:35:44 +0000
Message-ID: <424594.c3066032140@nixpkgs.nixlore.dev>
In-Reply-To: <424594@nixpkgs.nixlore.dev>
References: <424594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424594#issuecomment-3066032140
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can do the following:
> 
> ```nix
> type = types.listOf types.nonEmptyString;
> apply = lib.concatStringsSep "|";
> ```

Very interesting, didn't know about `apply` yet!
