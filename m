From: "Bohreromir" <Bohreromir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Mon, 07 Dec 2026 19:36:26 +0000
Message-ID: <405028.rc4830931446@nixpkgs.nixlore.dev>
In-Reply-To: <405028.rc4758457105@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.rc4758457105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r4830931446
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libyapi/package.nix b/pkgs/by-name/li/libyapi/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 libyapi.so.* -t $out/lib
> +    ln -s $(basename $out/lib/libyapi.so.*) $out/lib/libyapi.so
> +    install -Dm644 ../yapi.h ../ydef.h ../yversion.h -t $out/include/yapi
> +
> +    runHook postInstall
> +  '';

Done
