From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpp: init at 10.0.29
Date: Wed, 17 Jan 2024 15:35:19 +0000
Message-ID: <281320.rc1455876784@nixpkgs.nixlore.dev>
In-Reply-To: <281320.patch.57db427b6d89@nixpkgs.nixlore.dev>
References: <281320@nixpkgs.nixlore.dev> <281320.patch.57db427b6d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281320#discussion_r1455876784
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dpp/package.nix b/pkgs/by-name/dp/dpp/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    libopus
> +  ];
> +
> +  meta = {
> +    description = "Discord C++ Library";
> +    homepage = "https://github.com/brainboxdotcc/DPP";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ xbz ];

```suggestion
    maintainers = with lib.maintainers; [ xbz ];
    platforms = lib.platforms.unix;
```
if you've also tested it on macOS.
