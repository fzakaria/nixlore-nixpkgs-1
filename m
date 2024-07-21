From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Sun, 21 Jul 2024 13:59:21 +0000
Message-ID: <326272.rc1685746149@nixpkgs.nixlore.dev>
In-Reply-To: <326272.rc1685737531@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev> <326272.rc1685737531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#discussion_r1685746149
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      install -D -t $out/lib ${wrapperLibName}
> +    '';
> +  };
> +in stdenv.mkDerivation {
> +  pname = "libfprint-2-tod1-broadcom";
> +  inherit src version;
> +
> +  buildInputs       = [ libfprint-tod openssl wrapperLib ];

Done, thanks for the pointer!
