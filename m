From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notmuch-bower: add update script
Date: Wed, 19 Feb 2025 19:49:10 +0000
Message-ID: <383226.rc1962282359@nixpkgs.nixlore.dev>
In-Reply-To: <383226.rc1962267300@nixpkgs.nixlore.dev>
References: <383226@nixpkgs.nixlore.dev> <383226.rc1962267300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383226#discussion_r1962282359
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notmuch-bower/package.nix b/pkgs/by-name/no/notmuch-bower/package.nix
> @@ -21,10 +22,13 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-CqA9JU/ujqIn/NvtbPtSWxKDYCv4oDdLCgbf2jj9Av4=";
>    };
>  
> +  passthru.updateScript = nix-update-script { };

I think the general idea is: if you are using nix-update-script as is without additional parameters, then you don't
