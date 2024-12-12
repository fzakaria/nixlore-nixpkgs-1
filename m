From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hellwal: init at 1.0.2
Date: Thu, 12 Dec 2024 21:18:51 +0000
Message-ID: <364360.rc1882899326@nixpkgs.nixlore.dev>
In-Reply-To: <364360.rc1882853131@nixpkgs.nixlore.dev>
References: <364360@nixpkgs.nixlore.dev> <364360.rc1882853131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364360#discussion_r1882899326
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hellwal/package.nix b/pkgs/by-name/he/hellwal/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    longDescription = ''
> +      Pywal-like color palette generator, but faster and in C.
> +    '';
> +    license = lib.licenses.mit;
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +    ];

I'm not sure about `platforms.all` either. Set it to `platforms.unix` for now.
