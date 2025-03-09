From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.45.2 -> 0.45.3
Date: Sun, 09 Mar 2025 10:29:44 +0000
Message-ID: <388401.rc1986285420@nixpkgs.nixlore.dev>
In-Reply-To: <388401.patch.37808a6c32c6@nixpkgs.nixlore.dev>
References: <388401@nixpkgs.nixlore.dev> <388401.patch.37808a6c32c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388401#discussion_r1986285420
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/tantivy-go/default.nix b/pkgs/by-name/an/anytype/tantivy-go/default.nix
> @@ -6,17 +6,17 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "tantivy-go";
> -  version = "0.3.1";
> +  version = "1.0.1";

This likewise didn't exist at the time of release of `0.45.3` and is a major update.
