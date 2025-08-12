From: "astrobeastie" <astrobeastie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stormchecker: init at 1.10.0
Date: Tue, 12 Aug 2025 11:56:32 +0000
Message-ID: <419571.rc2269608396@nixpkgs.nixlore.dev>
In-Reply-To: <419571.rc2165906146@nixpkgs.nixlore.dev>
References: <419571@nixpkgs.nixlore.dev> <419571.rc2165906146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419571#discussion_r2269608396
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stormchecker/carl.nix b/pkgs/by-name/st/stormchecker/carl.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    ginac
> +    gtest
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "EIGEN3_INCLUDE_DIR" "${eigen}/include/eigen3")

I do not know why it is necessary, but the headers aren't found otherwise
