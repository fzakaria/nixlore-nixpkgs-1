From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: fix electron version
Date: Sun, 08 Sep 2024 05:30:45 +0000
Message-ID: <340427.rc1749084782@nixpkgs.nixlore.dev>
In-Reply-To: <340427.patch.416c6ee2174b@nixpkgs.nixlore.dev>
References: <340427@nixpkgs.nixlore.dev> <340427.patch.416c6ee2174b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340427#discussion_r1749084782
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5543,10 +5543,7 @@ with pkgs;
>  
>    loccount = callPackage ../development/tools/misc/loccount { };
>  
> -  logseq = callPackage ../by-name/lo/logseq/package.nix {
> -    # electron version from: https://github.com/logseq/logseq/blob/0.10.9/package.json#L116
> -    electron = electron_27;
> -  };
> +  logseq = callPackage ../by-name/lo/logseq/package.nix { };

as per `Vet nixpkgs / nixpkgs-vet` check this line should be removed
