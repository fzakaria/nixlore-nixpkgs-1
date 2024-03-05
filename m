From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Tue, 05 Mar 2024 20:35:34 +0000
Message-ID: <293058.rc1513471851@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1512972186@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1512972186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1513471851
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +      rev = "${version}";
> +      hash = "sha256-O/Td2WccTr4Fa8U64/lVfnidSIH5t3gWuFXCsEVf7bk=";
> +    };
> +
> +    postInstall = ''
> +      mv src/xrt/compositor/libcomp_main.a $out/lib/libcomp_main.a
> +    '';
> +  };

The dev of WiVRn themself said to use the exact version they have in the CMakeList because it works. I had originally used a different version but had build problems that were solved by pinning.
