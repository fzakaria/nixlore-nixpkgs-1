From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Wed, 27 Nov 2024 15:59:28 +0000
Message-ID: <350645.rc1860915875@nixpkgs.nixlore.dev>
In-Reply-To: <350645.rc1860347843@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.rc1860347843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1860915875
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdsadmin/package.nix b/pkgs/by-name/pd/pdsadmin/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  meta = {
> +    description = "Admin scripts for Bluesky Personal Data Server (PDS)";
> +    homepage = "https://github.com/bluesky-social/pds";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];

I assume you mean `pds.meta`, not `pdf.meta`
