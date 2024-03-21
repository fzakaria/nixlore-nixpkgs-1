From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Thu, 21 Mar 2024 12:09:27 +0000
Message-ID: <288072.rc1533778950@nixpkgs.nixlore.dev>
In-Reply-To: <288072.rc1533399126@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.rc1533399126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1533778950
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2613,6 +2613,10 @@ with pkgs;
>  
>    _86Box = callPackage ../applications/emulators/86box { };
>  
> +  _86Box-with-roms = callPackage ../applications/emulators/86box {
> +    unfreeEnableRoms = true;

Do you think it would be better to use `pkgs/by-name` instead then override?
