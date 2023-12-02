From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-meta: rename to mihomo
Date: Sat, 02 Dec 2023 14:29:22 +0000
Message-ID: <271658.rc1412808206@nixpkgs.nixlore.dev>
In-Reply-To: <271658.rc1412804157@nixpkgs.nixlore.dev>
References: <271658@nixpkgs.nixlore.dev> <271658.rc1412804157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271658#discussion_r1412808206
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mihomo/default.nix b/pkgs/tools/networking/mihomo/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  meta = with lib; {
> +    description = ''
> +      A simple Python Pydantic model for Honkai: Star Rail parsed data from the Mihomo API
> +    '';
> +    homepage = "https://github.com/MetaCubeX/mihomo";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ oluceps ];
> +    mainProgram = "mihomo";

> Can we provide an alias for its original name `clash-meta`? This may enhance backward compatibility for legacy third-party programs or scripts.

Alias added, attached a warning.
