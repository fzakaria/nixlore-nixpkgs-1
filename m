From: "yoctocell" <yoctocell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.lark-oapi: init at 1.3.6
Date: Wed, 26 Mar 2025 15:46:43 +0000
Message-ID: <355381.rc2014479207@nixpkgs.nixlore.dev>
In-Reply-To: <355381.rc2012449916@nixpkgs.nixlore.dev>
References: <355381@nixpkgs.nixlore.dev> <355381.rc2012449916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355381#discussion_r2014479207
X-GitHub-Login: yoctocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12068,6 +12068,11 @@ self: super: with self; {
>  
>    protobuf3-to-dict = callPackage ../development/python-modules/protobuf3-to-dict { };
>  
> +  # Protobuf 3.x
> +  protobuf3 = callPackage ../development/python-modules/protobuf/3.nix {

Good catch, fixed now.
