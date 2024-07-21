From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Sun, 21 Jul 2024 13:16:14 +0000
Message-ID: <326272.rc1685737531@nixpkgs.nixlore.dev>
In-Reply-To: <326272.patch.e6e55fbe78f0@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev> <326272.patch.e6e55fbe78f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#discussion_r1685737531
X-GitHub-Login: jtojnar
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

Would be nice if you could use `nixfmt-rfc-style` to format this since it is going to be enforced for `by-name` packages soon.
