From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serverless: use buildNpmPackage
Date: Thu, 07 Dec 2023 11:53:40 +0000
Message-ID: <271034.rc1418848946@nixpkgs.nixlore.dev>
In-Reply-To: <271034.patch.64502c3e0916@nixpkgs.nixlore.dev>
References: <271034@nixpkgs.nixlore.dev> <271034.patch.64502c3e0916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271034#discussion_r1418848946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -120,6 +120,7 @@ mapAliases {
>    reveal-md = pkgs.reveal-md; # added 2023-07-31
>    inherit (pkgs) rtlcss; # added 2023-08-29
>    s3http = throw "s3http was removed because it was abandoned upstream"; # added 2023-08-18
> +  inherit (pkgs) serverless; # Added 2023-11-29

@pbsds this is the alias you wanted to see :)
