From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/couchdb: Add support for additional config files
Date: Wed, 11 Dec 2024 05:57:34 +0000
Message-ID: <358006.rc1879391042@nixpkgs.nixlore.dev>
In-Reply-To: <358006.rc1853219574@nixpkgs.nixlore.dev>
References: <358006@nixpkgs.nixlore.dev> <358006.rc1853219574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358006#discussion_r1879391042
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/couchdb.nix b/nixos/modules/services/databases/couchdb.nix
> @@ -134,6 +151,13 @@ in {
>            Extra configuration. Overrides any other configuration.

It would be a breaking change, yes. You can change it if you want to. (Breaking changes are only limited a few weeks per year.)

Progress towards converting all extraConfig-like attributes is tracked here: #144575
