From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ananicy-rules-cachyos: unstable-2024-04-10 -> unstable-2024-04-16
Date: Tue, 16 Apr 2024 17:39:47 +0000
Message-ID: <304469.rc1567734111@nixpkgs.nixlore.dev>
In-Reply-To: <304469.rc1567698551@nixpkgs.nixlore.dev>
References: <304469@nixpkgs.nixlore.dev> <304469.rc1567698551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304469#discussion_r1567734111
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ananicy-rules-cachyos/default.nix b/pkgs/misc/ananicy-rules-cachyos/default.nix
> @@ -1,30 +1,31 @@
> [...]
>      runHook preInstall
> -    mkdir -p $out
> -    cp -r * $out
> -    rm $out/README.md
> +    install -d $out/etc/ananicy.d
> +    cp -r * $out/etc/ananicy.d
> +    rm $out/etc/ananicy.d/README.md
> +    rm $out/etc/ananicy.d/LICENSE

Sure, thanks!
