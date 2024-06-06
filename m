From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: 0.5.1.0 -> 9.6.2
Date: Thu, 06 Jun 2024 22:27:24 +0000
Message-ID: <317840.rc1630340359@nixpkgs.nixlore.dev>
In-Reply-To: <317840@nixpkgs.nixlore.dev>
References: <317840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317840#discussion_r1630340359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wstunnel-rust/package.nix b/pkgs/by-name/ws/wstunnel-rust/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mainProgram = "wstunnel";
> +    homepage    = "https://github.com/erebe/wstunnel";
> +    license     = with licenses; [ bsd3Clear ];
> +    maintainers = with maintainers; [ neverbehave ];
> +    platforms   = platforms.linux;
> +  };
> +}
> +

there is one new line to much here
