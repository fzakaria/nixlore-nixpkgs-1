From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asdbctl: init at 1.0.0
Date: Sun, 23 Mar 2025 15:38:46 +0000
Message-ID: <392023.rc2009147897@nixpkgs.nixlore.dev>
In-Reply-To: <392023.rc2008990695@nixpkgs.nixlore.dev>
References: <392023@nixpkgs.nixlore.dev> <392023.rc2008990695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392023#discussion_r2009147897
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asdbctl/package.nix b/pkgs/by-name/as/asdbctl/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 \
> +      rules.d/20-asd-backlight.rules \
> +      $out/lib/udev/rules.d/20-asd-backlight.rules
> +  '';
> +

the version check will use `--help` by default which this program does have
