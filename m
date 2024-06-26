From: "Rookeur" <Rookeur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryninja: init at 4.0.0
Date: Wed, 26 Jun 2024 18:07:10 +0000
Message-ID: <322496.rc1655317805@nixpkgs.nixlore.dev>
In-Reply-To: <322496.rc1654401711@nixpkgs.nixlore.dev>
References: <322496@nixpkgs.nixlore.dev> <322496.rc1654401711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322496#discussion_r1655317805
X-GitHub-Login: Rookeur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -149,6 +149,12 @@ in mkLicense lset) ({
>      fullName = " BitTorrent Open Source License v1.1";
>    };
>  
> +  binaryninja = {
> +    fullName = "Binaryninja Non-Commercial License Agreement";
> +    url = "https://docs.binary.ninja/about/license.html";
> +    free = false;
> +  };

fixed
