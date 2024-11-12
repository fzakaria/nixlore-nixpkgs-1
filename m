From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprwall: init at 0.1.8
Date: Tue, 12 Nov 2024 13:30:08 +0000
Message-ID: <355386.rc1838105083@nixpkgs.nixlore.dev>
In-Reply-To: <355386.rc1838030401@nixpkgs.nixlore.dev>
References: <355386@nixpkgs.nixlore.dev> <355386.rc1838030401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355386#discussion_r1838105083
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprwall/package.nix b/pkgs/by-name/hy/hyprwall/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +        "Utility"
> +      ];
> +      keywords = [
> +        "wallpaper"
> +        "hyprwall"
> +      ];
> +    })
> +  ];

I don't really know how to override the install phase to store the binary in the bin folder, hence the workaround
