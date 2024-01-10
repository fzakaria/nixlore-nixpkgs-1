From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nh: 3.4.12 -> 3.5.1; add passthru.updateScript and use makeBinaryWrapper
Date: Wed, 10 Jan 2024 20:14:07 +0000
Message-ID: <280108.rc1447919841@nixpkgs.nixlore.dev>
In-Reply-To: <280108.patch.b0324257640d@nixpkgs.nixlore.dev>
References: <280108@nixpkgs.nixlore.dev> <280108.patch.b0324257640d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280108#discussion_r1447919841
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -11,7 +12,7 @@
>  assert use-nom -> nix-output-monitor != null;
>  
>  let
> -  version = "3.4.12";
> +  version = "3.5.0";

needs 3.5.1
