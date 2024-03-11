From: "purefns" <purefns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpfeeds: init at 3.1.0
Date: Mon, 11 Mar 2024 23:59:30 +0000
Message-ID: <294581.rc1520575312@nixpkgs.nixlore.dev>
In-Reply-To: <294581.rc1518882067@nixpkgs.nixlore.dev>
References: <294581@nixpkgs.nixlore.dev> <294581.rc1518882067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294581#discussion_r1520575312
X-GitHub-Login: purefns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hpfeeds/default.nix b/pkgs/development/python-modules/hpfeeds/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    wrapt
> +  ];
> +
> +  meta = {
> +    description = "Honeynet Project generic authenticated datafeed protocol";
> +    homepage = "https://github.com/hpfeeds/hpfeeds";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = [ ];

Good to go
