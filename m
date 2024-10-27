From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] objfw: init at 1.1.7
Date: Sun, 27 Oct 2024 21:43:58 +0000
Message-ID: <348756.rc1818188352@nixpkgs.nixlore.dev>
In-Reply-To: <348756.rc1817965352@nixpkgs.nixlore.dev>
References: <348756@nixpkgs.nixlore.dev> <348756.rc1817965352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348756#discussion_r1818188352
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    runHook preConfigure
> +    ./autogen.sh
> +    ./configure --prefix=$out --without-tls
> +    runHook postConfigure
> +  '';
> +
> +  doCheck = true;
> +  checkPhase = "make check";

Thanks for the review. I've integrated these changes now, and am awaiting OfBorg!
