From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] l8w8jwt: init at 2.5.0
Date: Tue, 08 Jul 2025 03:14:57 +0000
Message-ID: <419637.rc2191388968@nixpkgs.nixlore.dev>
In-Reply-To: <419637.patch.05810d4eb44f@nixpkgs.nixlore.dev>
References: <419637@nixpkgs.nixlore.dev> <419637.patch.05810d4eb44f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419637#discussion_r2191388968
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/l8/l8w8jwt/package.nix b/pkgs/by-name/l8/l8w8jwt/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  # buildInputs = [ ];
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = [
> +    "-DL8W8JWT_PACKAGE=On"
> +    "-DCMAKE_BUILD_TYPE=Release"

This should not be needed?
