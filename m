From: "k3yss" <k3yss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bend: 0.2.9 -> 0.2.22, hvm: 2.0.12 -> 2.0.17
Date: Mon, 27 May 2024 07:15:20 +0000
Message-ID: <314965.rc1615581406@nixpkgs.nixlore.dev>
In-Reply-To: <314965.patch.65ad68991298@nixpkgs.nixlore.dev>
References: <314965@nixpkgs.nixlore.dev> <314965.patch.65ad68991298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314965#discussion_r1615581406
X-GitHub-Login: k3yss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bend/package.nix b/pkgs/by-name/be/bend/package.nix
> @@ -9,18 +8,16 @@
> [...]
>      rev = "refs/tags/${version}";
> -    hash = "sha256-MEfB2SBJN7uEwfZGoEL7DQXsr1fccdZyGyzHtNv9wow=";
> +    hash = "sha256-5qcj3KfgcB5tbVSJUSOVQDAhEpPE8SFoT0g9syHbFCA=";
>    };
>  
> -  cargoHash = "sha256-+i+Y3MgCBVN3REmPwAjm2SiF9FJ0i05czmPKB8JtAFM=";
> -
> -  RUSTC_BOOTSTRAP = true;

Is there a reason why we removed `RUSTC_BOOTSTRAP = true` ?  It is mentioned [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#using-community-maintained-rust-toolchains-using-community-maintained-rust-toolchains) we need it to use rust nightly.
