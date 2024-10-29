From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: init at 0.7.0
Date: Tue, 29 Oct 2024 03:47:06 +0000
Message-ID: <351974.rc1820043129@nixpkgs.nixlore.dev>
In-Reply-To: <351974.patch.d8aa5f4178aa@nixpkgs.nixlore.dev>
References: <351974@nixpkgs.nixlore.dev> <351974.patch.d8aa5f4178aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351974#discussion_r1820043129
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +      "tun-0.6.1" = "sha256-j4yQSu4Mw7DBFak8vJGQomYq81+pfaeEDdN4NNBve+E=";
> +      "unix-udp-sock-0.7.0" = "sha256-TekBfaxecFPpOfq7PVjLHwc0uIp3yJGV/Cgav5VfKaA=";
> +    };
> +  };
> +
> +  env.PROTOC = "${protobuf}/bin/protoc";
> +
> +  doCheck = false;

Add reason in comment near it
