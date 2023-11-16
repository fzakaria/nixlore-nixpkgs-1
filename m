From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.llm: init at version 0.12
Date: Thu, 16 Nov 2023 10:59:16 +0000
Message-ID: <264835.rc1395522951@nixpkgs.nixlore.dev>
In-Reply-To: <264835.patch.fb32415b769e@nixpkgs.nixlore.dev>
References: <264835@nixpkgs.nixlore.dev> <264835.patch.fb32415b769e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264835#discussion_r1395522951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6362,6 +6362,8 @@ self: super: with self; {
>      inherit (pkgs) fuse;
>    };
>  
> +  llm = callPackage ../development/python-modules/llm { };

Is this just a cli or also a library? If only the first, we shouldn't add this line here
