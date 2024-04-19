From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow-tls: init at 0.2.25
Date: Fri, 19 Apr 2024 16:34:30 +0000
Message-ID: <295581.rc1572639488@nixpkgs.nixlore.dev>
In-Reply-To: <295581.patch.44682450e834@nixpkgs.nixlore.dev>
References: <295581@nixpkgs.nixlore.dev> <295581.patch.44682450e834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295581#discussion_r1572639488
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow-tls/package.nix b/pkgs/by-name/sh/shadow-tls/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "shadow-tls";
> +    rev = "v${version}";
> +    hash = "sha256-T+GPIrcME6Wq5sdfIt4t426/3ew5sUQMykYeZ6zw1ko=";
> +  };
> +
> +  cargoHash = "sha256-w+DQeiQAtVsTw1VJhntX1FXymgS0fxsXiUmd6OjVWLQ=";
> +
> +  RUSTC_BOOTSTRAP = 1;

Is this still needed?
