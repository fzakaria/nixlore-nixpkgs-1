From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo: init at 4.64
Date: Sun, 16 Feb 2025 16:07:57 +0000
Message-ID: <381582.rc1957360504@nixpkgs.nixlore.dev>
In-Reply-To: <381582.rc1957233331@nixpkgs.nixlore.dev>
References: <381582@nixpkgs.nixlore.dev> <381582.rc1957233331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381582#discussion_r1957360504
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/lib
> +    cp -r ./lib $out/lib/
> +    cp ./E-IMZO.jar $out/lib/
> +    cp ./E-IMZO.pem $out/lib/
> +    cp ./truststore.jks $out/lib/
> +    cp -r "${exec}" $out/bin/e-imzo

Yes but what is that other lib for inside of `lib/e-imzo`?
