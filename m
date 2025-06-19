From: "luigifab" <luigifab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awf: 1.4.0 -> 3.0.0
Date: Thu, 19 Jun 2025 07:44:00 +0000
Message-ID: <417475.rc2156363959@nixpkgs.nixlore.dev>
In-Reply-To: <417475.rc2155414731@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev> <417475.rc2155414731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475#discussion_r2156363959
X-GitHub-Login: luigifab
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

gtk5 isn't yet released, but I already prepared configure/make and packages for gtk5 when I added all configure options
