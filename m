From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.easee: init at 0.9.67
Date: Sun, 22 Dec 2024 14:43:35 +0000
Message-ID: <367381.rc1894956004@nixpkgs.nixlore.dev>
In-Reply-To: <367381.r2519644464@nixpkgs.nixlore.dev>
References: <367381@nixpkgs.nixlore.dev> <367381.r2519644464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367381#discussion_r1894956004
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysignalr/default.nix b/pkgs/development/python-modules/pysignalr/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Modern, reliable and async-ready client for SignalR protocol";
> +    homepage = "https://github.com/baking-bad/pysignalr";
> +    changelog = "https://github.com/baking-bad/pysignalr/releases/tag/${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ dandellion ];

Define this without `with` please.
