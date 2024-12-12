From: "kusold" <kusold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/couchdb: Add support for additional config files
Date: Thu, 12 Dec 2024 06:15:10 +0000
Message-ID: <358006.rc1881447140@nixpkgs.nixlore.dev>
In-Reply-To: <358006.rc1853219574@nixpkgs.nixlore.dev>
References: <358006@nixpkgs.nixlore.dev> <358006.rc1853219574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358006#discussion_r1881447140
X-GitHub-Login: kusold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/couchdb.nix b/nixos/modules/services/databases/couchdb.nix
> @@ -134,6 +151,13 @@ in {
>            Extra configuration. Overrides any other configuration.

Neat. I didn't know there was an RFC to do that.

I squashed all my commits related to additional config files into a single commit, and added a new one for RFC42. Would you like me to squash that one as well so that this entire PR is a single commit? Or would you like me to keep them separate since it is it's own unique initiative?
