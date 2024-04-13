From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Sat, 13 Apr 2024 10:33:23 +0000
Message-ID: <302688.rc1563941208@nixpkgs.nixlore.dev>
In-Reply-To: <302688.patch.9a45929ac7fb@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev> <302688.patch.9a45929ac7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#discussion_r1563941208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11519,12 +11519,21 @@ with pkgs;
> [...]
> +    withKerberos = true;
> +  };
> +
>    openssh_hpn = opensshPackages.openssh_hpn.override {
>      etcDir = "/etc/ssh";
>    };
>  
> +  openssh_hpnWithKerberos= openssh_hpn.override {

Missing space before =
