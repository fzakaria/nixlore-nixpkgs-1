From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simde: init at 0.7.6
Date: Wed, 01 Nov 2023 01:37:48 +0000
Message-ID: <264701.rc1378310954@nixpkgs.nixlore.dev>
In-Reply-To: <264701.patch.6ef9394016d9@nixpkgs.nixlore.dev>
References: <264701@nixpkgs.nixlore.dev> <264701.patch.6ef9394016d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264701#discussion_r1378310954
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simde/package.nix b/pkgs/by-name/si/simde/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://simd-everywhere.github.io";
> +    description = "Implementations of SIMD instruction sets for systems which don't natively support them.";
> +    license = with licenses; [mit];
> +    platforms = platforms.unix;
> +  };

Would you mind adding yourself as package maintainer? I'm not able to find you in the maintainer list, so maybe you'll have to add yourself there as well?
