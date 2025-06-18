From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awf: 1.4.0 -> 3.0.0
Date: Wed, 18 Jun 2025 20:39:38 +0000
Message-ID: <417475.rc2155454021@nixpkgs.nixlore.dev>
In-Reply-To: <417475.rc2155414731@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev> <417475.rc2155414731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475#discussion_r2155454021
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awf/package.nix b/pkgs/by-name/aw/awf/package.nix
> @@ -29,23 +32,54 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      gtk2
>      gtk3
> +    gtk4
>    ];
>  
> +  configureFlags = [ "--disable-gtk5" ];

Sorry, I noticed you were the dev behind `awf-extended`. Not sure whether or not this should go in nixpkgs though...
