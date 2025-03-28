From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouseless: init at 0.2.0
Date: Fri, 28 Mar 2025 01:02:03 +0000
Message-ID: <393066.rc2017773878@nixpkgs.nixlore.dev>
In-Reply-To: <393066.rc2012099180@nixpkgs.nixlore.dev>
References: <393066@nixpkgs.nixlore.dev> <393066.rc2012099180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393066#discussion_r2017773878
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouseless/package.nix b/pkgs/by-name/mo/mouseless/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "jbensmann";
> +    repo = "mouseless";
> +    rev = "v${version}";
> +    hash = "sha256-iDSTV2ugvHoBuQWmMg2ILXP/Mlt7eq5B2dVaB0jwJOE=";
> +  };
> +
> +  meta = with lib; {
> +    description = "A replacement for the mouse in Linux";

the [nixpkgs manual explicitly states](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description) not to start your description with "A"
