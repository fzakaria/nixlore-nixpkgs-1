From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Wed, 15 May 2024 08:43:02 +0000
Message-ID: <311299.rc1601214103@nixpkgs.nixlore.dev>
In-Reply-To: <311299.rc1600574997@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev> <311299.rc1600574997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#discussion_r1601214103
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -274,6 +274,70 @@ rec {
>  
>    };
>  
> +  # Format for defining configuration of some PHP services, that use "include 'config.php';" approach.
> +  php = {finalVariable ? null}: with lib; let

Now I wonder if it maybe should be moved into separate file like the java-properties.
