From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-io-dkms: 1.0.2 -> 1.0.4
Date: Thu, 24 Oct 2024 13:18:55 +0000
Message-ID: <350933.rc1814978049@nixpkgs.nixlore.dev>
In-Reply-To: <350933.patch.416f93d21c47@nixpkgs.nixlore.dev>
References: <350933@nixpkgs.nixlore.dev> <350933.patch.416f93d21c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350933#discussion_r1814978049
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-io/default.nix b/pkgs/os-specific/linux/system76-io/default.nix
> @@ -27,12 +27,13 @@ stdenv.mkDerivation {
> [...]
> +    license = lib.licenses.gpl2Plus;
> +    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" ];
> +    broken = lib.versionOlder kernel.version "5.10";
> +    description = "DKMS module for controlling System76 Io board";
>      homepage = "https://github.com/pop-os/system76-io-dkms";
>    };
>  }
> +

Did you mean to commit this white space?
