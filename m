From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Thu, 30 Apr 2026 11:58:56 +0000
Message-ID: <401753.rc3167725700@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc3109970501@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc3109970501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r3167725700
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  meta = {
> +    description = "Math classes and functions for robot applications";
> +    homepage = "https://gazebosim.org/home";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.unix ++ lib.platforms.windows;
> +    maintainers = with lib.maintainers; [ guelakais ];
> +  };

@Guelakais thoughts on this? I think this PR would be in a good state after this.
