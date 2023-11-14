From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-osd: init at unstable-2023-11-15
Date: Tue, 14 Nov 2023 23:31:21 +0000
Message-ID: <266323.rc1393439273@nixpkgs.nixlore.dev>
In-Reply-To: <266323.rc1393401867@nixpkgs.nixlore.dev>
References: <266323@nixpkgs.nixlore.dev> <266323.rc1393401867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266323#discussion_r1393439273
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-osd/package.nix b/pkgs/by-name/co/cosmic-osd/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      "softbuffer-0.2.0" = "sha256-VD2GmxC58z7Qfu/L+sfENE+T8L40mvUKKSfgLmCTmjY=";
> +      "taffy-0.3.11" = "sha256-0hXOEj6IjSW8e1t+rvxBFX6V9XRum3QO2Des1XlHJEw=";
> +    };
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libxkbcommon wayland udev ];
> +

done
