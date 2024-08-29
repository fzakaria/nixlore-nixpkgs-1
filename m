From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Thu, 29 Aug 2024 13:48:35 +0000
Message-ID: <326102.rc1736250417@nixpkgs.nixlore.dev>
In-Reply-To: <326102.rc1735383198@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev> <326102.rc1735383198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#discussion_r1736250417
X-GitHub-Login: auroraanna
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

we would have to modify it
