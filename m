From: "Rishabh5321" <Rishabh5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Thu, 03 Apr 2025 11:51:47 +0000
Message-ID: <395656.rc2026838732@nixpkgs.nixlore.dev>
In-Reply-To: <395656.rc2026805183@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev> <395656.rc2026805183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#discussion_r2026838732
X-GitHub-Login: Rishabh5321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    Type=Application
> +    Name=Better Control
> +    Comment=System control panel utility
> +    Exec=$out/bin/better-control
> +    Icon=better-control
> +    Categories=Utility;System;
> +    Terminal=false
> +    EOF

There is desktop file in src should I simply copy that or should I make use of `makeDesktopItem`.
