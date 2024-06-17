From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Mon, 17 Jun 2024 02:05:13 +0000
Message-ID: <320396.rc1642066491@nixpkgs.nixlore.dev>
In-Reply-To: <320396.patch.a53505b4523b@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev> <320396.patch.a53505b4523b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#discussion_r1642066491
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwtch/package.nix b/pkgs/by-name/cw/cwtch/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    cp build/linux/libCwtch.h $out/include/libCwtch.h
> +    cp build/linux/libCwtch.*.so $out/lib/libCwtch.so
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A decentralized, privacy-preserving, multi-party messaging protocol";
> +    homePage = "https://cwtch.im/";

`homepage` lowercase.
