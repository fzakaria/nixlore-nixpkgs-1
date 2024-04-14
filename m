From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal: init at 1.0.207
Date: Sun, 14 Apr 2024 18:54:37 +0000
Message-ID: <303924.rc1564874580@nixpkgs.nixlore.dev>
In-Reply-To: <303924.rc1564484388@nixpkgs.nixlore.dev>
References: <303924@nixpkgs.nixlore.dev> <303924.rc1564484388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303924#discussion_r1564874580
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/tabby/default.nix b/pkgs/applications/terminal-emulators/tabby/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    END
> +
> +    chmod +x $out/bin/tabby
> +
> +    substituteInPlace $out/share/applications/tabby.desktop \
> +      --replace "/opt" $out/opt
> +  '';
> +}

Just add yourself as the maintainer
