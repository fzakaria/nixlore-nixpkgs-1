From: "mi-ael" <mi-ael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvas-smb: init at 22.5.6
Date: Mon, 03 Jun 2024 07:47:13 +0000
Message-ID: <308588.rc1623927255@nixpkgs.nixlore.dev>
In-Reply-To: <308588.rc1623659269@nixpkgs.nixlore.dev>
References: <308588@nixpkgs.nixlore.dev> <308588.rc1623659269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308588#discussion_r1623927255
X-GitHub-Login: mi-ael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvas-smb/package.nix b/pkgs/by-name/op/openvas-smb/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    popt
> +    libunistring
> +  ];
> +
> +  patches = [
> +    # add default config header for heimdal https://github.com/heimdal/heimdal/blob/master/include/heim_threads.h
> +    ./0001-add-heim_threads.h.patch
> +  ];

Thanks for the feedback! Changed it to use fetchurl and cp. "nixpkgs-review pr 308588" still succeeds.
