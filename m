From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obj-magic: init at unstable-2020-09-20
Date: Wed, 15 May 2024 12:50:59 +0000
Message-ID: <306627.rc1601587745@nixpkgs.nixlore.dev>
In-Reply-To: <306627.rc1601584358@nixpkgs.nixlore.dev>
References: <306627@nixpkgs.nixlore.dev> <306627.rc1601584358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306627#discussion_r1601587745
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj-magic/package.nix b/pkgs/by-name/ob/obj-magic/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D obj-magic $out/bin/obj-magic
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

https://github.com/NixOS/nixpkgs/issues/292468
