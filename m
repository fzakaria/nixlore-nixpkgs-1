From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-tasks: init at 0-unstable-2024-04-30
Date: Fri, 19 Apr 2024 17:07:20 +0000
Message-ID: <305008.rc1572674126@nixpkgs.nixlore.dev>
In-Reply-To: <305008.rc1571002180@nixpkgs.nixlore.dev>
References: <305008@nixpkgs.nixlore.dev> <305008.rc1571002180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305008#discussion_r1572674126
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-tasks/package.nix b/pkgs/by-name/co/cosmic-tasks/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    darwin.apple_sdk.frameworks.Metal
> +    darwin.apple_sdk.frameworks.QuartzCore
> +    darwin.apple_sdk.frameworks.Security
> +  ] ++ lib.optionals stdenv.isLinux [
> +    wayland
> +  ];
> +
> +  postFixup = ''

I don't think so?
