From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dsym: init at 1.0.3
Date: Wed, 25 Jun 2025 16:09:07 +0000
Message-ID: <419494.rc2167097223@nixpkgs.nixlore.dev>
In-Reply-To: <419494.rc2163538712@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev> <419494.rc2163538712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494#discussion_r2167097223
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dsym/default.nix b/pkgs/tools/misc/dsym/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "dsym"
> +  ];
> +
> +  meta = {
> +    description = "Manage your dotfiles";
> +    homepage = "https://github.com/nerdbude/dsym";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ 0x17 ];

Not necessary, they copied the recipe to `pkgs/by-name`, but forgot to remove from here
