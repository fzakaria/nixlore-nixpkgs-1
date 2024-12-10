From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/couchdb: Add support for additional config files
Date: Tue, 10 Dec 2024 17:31:00 +0000
Message-ID: <358006.rc1878525536@nixpkgs.nixlore.dev>
In-Reply-To: <358006.rc1868851541@nixpkgs.nixlore.dev>
References: <358006@nixpkgs.nixlore.dev> <358006.rc1868851541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358006#discussion_r1878525536
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/couchdb.nix b/nixos/modules/services/databases/couchdb.nix
> @@ -173,7 +193,7 @@ in {
>  
>      systemd.services.couchdb = {
>        description = "CouchDB Server";
> -      wantedBy = [ "multi-user.target" ];
> +      wantedBy = ["multi-user.target"];

Despite the name I don't think nixpkgs-fmt is the right tool (the repo was archived and points to nixfmt).

You can run nix-shell in the nixpkgs root and then run `nixfmt the-filename.nix`.
