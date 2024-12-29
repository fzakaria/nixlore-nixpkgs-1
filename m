From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Sun, 29 Dec 2024 21:53:05 +0000
Message-ID: <368017.rc1899198197@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1897456707@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1897456707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1899198197
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +
> +    # The Godot binary looks in "../lib" for gdextensions
> +    mkdir -p $out/share/lib
> +    mv $out/share/opengamepadui/*.so $out/share/lib
> +
> +    runHook postInstall
> +  '';
> +

I tested this with another package. Not actually. For the cargo case it will be left behind.
