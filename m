From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josh: 23.12.04 -> 24.08.14
Date: Wed, 14 Aug 2024 10:32:41 +0000
Message-ID: <334583.rc1716691309@nixpkgs.nixlore.dev>
In-Reply-To: <334583.rc1716657185@nixpkgs.nixlore.dev>
References: <334583@nixpkgs.nixlore.dev> <334583.rc1716657185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334583#discussion_r1716691309
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/josh/default.nix b/pkgs/applications/version-management/josh/default.nix
> @@ -17,17 +17,18 @@ in
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "josh";
> -  version = "23.12.04";
> -  JOSH_VERSION = "r${version}";

Done
