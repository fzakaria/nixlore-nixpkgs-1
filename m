From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpoases: init at 3.2.1
Date: Fri, 12 Apr 2024 07:20:11 +0000
Message-ID: <298325.rc1562135287@nixpkgs.nixlore.dev>
In-Reply-To: <298325.rc1562130926@nixpkgs.nixlore.dev>
References: <298325@nixpkgs.nixlore.dev> <298325.rc1562130926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298325#discussion_r1562135287
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qp/qpoases/package.nix b/pkgs/by-name/qp/qpoases/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +  ];
> +
> +  meta = with lib; {

This is only a library, there is no $out/bin in this package
