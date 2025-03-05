From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf3_20: remove
Date: Wed, 05 Mar 2025 04:26:42 +0000
Message-ID: <334067.rc1980668678@nixpkgs.nixlore.dev>
In-Reply-To: <334067.patch.23d2b40cae5f@nixpkgs.nixlore.dev>
References: <334067@nixpkgs.nixlore.dev> <334067.patch.23d2b40cae5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334067#discussion_r1980668678
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10648,11 +10648,6 @@ self: super: with self; {
>  
>    proto-plus = callPackage ../development/python-modules/proto-plus { };
>  
> -  # Protobuf 3.x
> -  protobuf3 = callPackage ../development/python-modules/protobuf/3.nix {

Did you mean to leave the file for the python derivation here? It seems to be unused now.
