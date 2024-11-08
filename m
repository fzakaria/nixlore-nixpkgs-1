From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packetry: init at 0.4.0
Date: Fri, 08 Nov 2024 19:33:20 +0000
Message-ID: <351392.rc1834961457@nixpkgs.nixlore.dev>
In-Reply-To: <351392.rc1834574096@nixpkgs.nixlore.dev>
References: <351392@nixpkgs.nixlore.dev> <351392.rc1834574096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351392#discussion_r1834961457
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  buildInputs =
> +    [
> +      gtk4
> +      pango
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk_11_0.frameworks.AppKit
> +    ];

Thanks for looking into it, this should be fine.
