From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Wed, 28 Aug 2024 23:16:06 +0000
Message-ID: <326102.rc1735383198@nixpkgs.nixlore.dev>
In-Reply-To: <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev> <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#discussion_r1735383198
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +      extraConfig = {
> +        "GenericName[en]" = "Computer network simulator";
> +        "GenericName[de]" = "Computer-Netzwerksimulator";
> +        "Comment[en]" = "A computer network simulator for secondary schools";
> +        "Comment[de]" = "Ein Computer-Netzwerksimulator für Bildungszwecke";
> +      };
> +    })
> +  ];

We should use the upstream [desktop file](https://gitlab.com/filius1/filius/-/blob/master/src/deb/filius.desktop) instead so everything stays in sync.
