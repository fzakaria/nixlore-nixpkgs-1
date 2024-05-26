From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.docarray: init at 0.40.0
Date: Sun, 26 May 2024 01:22:37 +0000
Message-ID: <296615.rc1614986431@nixpkgs.nixlore.dev>
In-Reply-To: <296615.patch.ce4a5cec9a16@nixpkgs.nixlore.dev>
References: <296615@nixpkgs.nixlore.dev> <296615.patch.ce4a5cec9a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296615#discussion_r1614986431
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3474,6 +3474,8 @@ self: super: with self; {
>  
>    dockerspawner = callPackage ../development/python-modules/dockerspawner { };
>  
> +  docarray = callPackage ../development/python-modules/docarray { };

Could you sort alphabetically?
