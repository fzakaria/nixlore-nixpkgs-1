From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf3_20: remove
Date: Thu, 06 Mar 2025 03:22:58 +0000
Message-ID: <334067.rc1982629058@nixpkgs.nixlore.dev>
In-Reply-To: <334067.rc1980668678@nixpkgs.nixlore.dev>
References: <334067@nixpkgs.nixlore.dev> <334067.rc1980668678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334067#discussion_r1982629058
X-GitHub-Login: aaronjheng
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

Nice catch. Since https://github.com/NixOS/nixpkgs/pull/355381 will revert this, I think we can leave it as is.
