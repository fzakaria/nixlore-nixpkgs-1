From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvas-smb: init at 22.5.6
Date: Sun, 02 Jun 2024 21:57:15 +0000
Message-ID: <308588.rc1623659269@nixpkgs.nixlore.dev>
In-Reply-To: <308588.patch.6324bc777cfe@nixpkgs.nixlore.dev>
References: <308588@nixpkgs.nixlore.dev> <308588.patch.6324bc777cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308588#discussion_r1623659269
X-GitHub-Login: SuperSandro2000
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

We can just copy the whole file, which makes diff's a lot easier to understand or copy that from the heimdal source.
