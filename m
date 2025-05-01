From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unblob: 25.1.8 -> 25.4.14
Date: Thu, 01 May 2025 23:14:34 +0000
Message-ID: <401146.rc2070916323@nixpkgs.nixlore.dev>
In-Reply-To: <401146.patch.50c4e9b2e095@nixpkgs.nixlore.dev>
References: <401146@nixpkgs.nixlore.dev> <401146.patch.50c4e9b2e095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401146#discussion_r2070916323
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18367,8 +18367,6 @@ self: super: with self; {
>  
>    unasync = callPackage ../development/python-modules/unasync { };
>  
> -  unblob-native = callPackage ../development/python-modules/unblob-native { };

please add unblob-native to pkgs/top-level/python-aliases.nix
