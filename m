From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json2cdn: init at 0.1.0 and add to pkgs.formats
Date: Wed, 20 Nov 2024 13:15:52 +0000
Message-ID: <357556.rc1850298724@nixpkgs.nixlore.dev>
In-Reply-To: <357556.patch.141f581d6f64@nixpkgs.nixlore.dev>
References: <357556@nixpkgs.nixlore.dev> <357556.patch.141f581d6f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357556#discussion_r1850298724
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -304,6 +304,31 @@ rec {
>  
>    };
>  
> +  cdn = {}: json {} // {

Doc comment required
