From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taschenrechner: init at 1.3.0
Date: Sun, 22 Oct 2023 10:47:25 +0000
Message-ID: <262603.rc1367881707@nixpkgs.nixlore.dev>
In-Reply-To: <262603.rc1367879893@nixpkgs.nixlore.dev>
References: <262603@nixpkgs.nixlore.dev> <262603.rc1367879893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262603#discussion_r1367881707
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taschenrechner/package.nix b/pkgs/by-name/ta/taschenrechner/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-SFgStvpcqEwus1JBs5ZyMHO1UD0oWV7mvS6o4v5gIFc=";
> +
> +  meta = with lib; {
> +    description = "A cli-calculator written in Rust";
> +    homepage = "https://gitlab.fem-net.de/mabl/taschenrechner";
> +    license = licenses.gpl3;

The cargo.toml says gpl3.0 https://gitlab.fem-net.de/mabl/taschenrechner/-/blob/main/Cargo.toml#L5 so I guess gpl3Only
