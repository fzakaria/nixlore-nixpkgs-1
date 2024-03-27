From: "Mintsuki" <Mintsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Wed, 27 Mar 2024 23:54:46 +0000
Message-ID: <298048.rc1542162145@nixpkgs.nixlore.dev>
In-Reply-To: <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1542162145
X-GitHub-Login: Mintsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  outputs = [ "out" "doc" "dev" "man" ];
> +
> +  meta = with lib; {
> +    homepage = "https://limine-bootloader.org/";
> +    description = "Limine Bootloader";
> +    # Caution. Some submodules have different licenses.
> +    license = licenses.bsd2;
> +    # The platforms on that the Liminine binary and helper tools can run, not

Spelling :^)
