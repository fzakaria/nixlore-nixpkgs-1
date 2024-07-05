From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hextazy: init at 0.2
Date: Fri, 05 Jul 2024 12:46:06 +0000
Message-ID: <324795.rc1666766627@nixpkgs.nixlore.dev>
In-Reply-To: <324795.rc1666731077@nixpkgs.nixlore.dev>
References: <324795@nixpkgs.nixlore.dev> <324795.rc1666731077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324795#discussion_r1666766627
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hextazy/package.nix b/pkgs/by-name/he/hextazy/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "hextazy";
> +    rev = "${version}";
> +    hash = "sha256-e1uoKMejdTz8KH7uFkZ9YCE1WTwaxCZjcxh4g2ermNY=";
> +  };
> +
> +  cargoHash = "sha256-5Z+ptr1JmeiP4hK8k+M1d189I0X53/jRUEFwgWGK3xQ=";
> +
> +  doInstallCheck = true;

I just copied it, I'll remove it and try without, I thought it may need to be explicitly set but I'm most likely wrong.
