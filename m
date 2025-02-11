From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: fix package
Date: Tue, 11 Feb 2025 10:45:01 +0000
Message-ID: <381121.rc1950616648@nixpkgs.nixlore.dev>
In-Reply-To: <381121.patch.542644d79bf3@nixpkgs.nixlore.dev>
References: <381121@nixpkgs.nixlore.dev> <381121.patch.542644d79bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381121#discussion_r1950616648
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -53,8 +53,8 @@ rustPlatform.buildRustPackage rec {
>      ];
>  
>    # skip defaults on darwin because foundationdb is not available

Please also alter the comment to reflect the reason
