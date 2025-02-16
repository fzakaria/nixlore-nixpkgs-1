From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo: init at 4.64
Date: Sun, 16 Feb 2025 16:05:31 +0000
Message-ID: <381582.rc1957360052@nixpkgs.nixlore.dev>
In-Reply-To: <381582.rc1957233331@nixpkgs.nixlore.dev>
References: <381582@nixpkgs.nixlore.dev> <381582.rc1957233331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381582#discussion_r1957360052
X-GitHub-Login: orzklv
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

Is this fine?

![telegram-cloud-photo-size-2-5301047584359573510-m](https://github.com/user-attachments/assets/bbd228e4-c808-40af-b388-4cb13c10337f)
