From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciinema_3: init at 3.0.0-rc.3
Date: Mon, 25 Nov 2024 20:35:53 +0000
Message-ID: <356056.rc1857313890@nixpkgs.nixlore.dev>
In-Reply-To: <356056.patch.27f056310829@nixpkgs.nixlore.dev>
References: <356056@nixpkgs.nixlore.dev> <356056.patch.27f056310829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356056#discussion_r1857313890
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciinema_3/package.nix b/pkgs/by-name/as/asciinema_3/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      repo = "asciinema";
> +      rev = "v${self.version}";
> +      hash = "sha256-TYJ17uVj8v1u630MTb033h0X3aYRXY9d89GjAxG8muk=";
> +    };
> +
> +    cargoHash = "sha256-CYDy0CedwG/ThTV+XOfOg8ncxF3tdTEGakmu4MXfiE4=";
> +
> +    nativeCheckInputs = [ python3Packages.python ];

```suggestion
    nativeCheckInputs = [ python3 ];
```
