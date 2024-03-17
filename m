From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sun, 17 Mar 2024 00:06:06 +0000
Message-ID: <293058.rc1527366184@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1527168338@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1527168338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1527366184
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +      repo = "monado";
> +      rev = version;
> +      hash = "sha256-O/Td2WccTr4Fa8U64/lVfnidSIH5t3gWuFXCsEVf7bk=";
> +    };
> +
> +    postInstall = ''
> +      mv src/xrt/compositor/libcomp_main.a $out/lib/libcomp_main.a
> +    '';

Also I don't know what `libcomp_main.a` is but if it needs to be installed for some reason then it's better to submit a patch updating CMakeLists.txt to do the installation
