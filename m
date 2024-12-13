From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/couchdb: Add support for additional config files
Date: Fri, 13 Dec 2024 07:56:41 +0000
Message-ID: <358006.rc1883511278@nixpkgs.nixlore.dev>
In-Reply-To: <358006.rc1853219574@nixpkgs.nixlore.dev>
References: <358006@nixpkgs.nixlore.dev> <358006.rc1853219574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358006#discussion_r1883511278
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/couchdb.nix b/nixos/modules/services/databases/couchdb.nix
> @@ -134,6 +151,13 @@ in {
>            Extra configuration. Overrides any other configuration.

Oh right, I must have misread that. It works fine like this I think.
