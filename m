From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httpie-desktop: init at 2024.1.2
Date: Sun, 12 May 2024 23:51:17 +0000
Message-ID: <311163.rc1597743788@nixpkgs.nixlore.dev>
In-Reply-To: <311163.patch.c22931f8a383@nixpkgs.nixlore.dev>
References: <311163@nixpkgs.nixlore.dev> <311163.patch.c22931f8a383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311163#discussion_r1597743788
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httpie-desktop/package.nix b/pkgs/by-name/ht/httpie-desktop/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "sha256-OOP1l7J2BgO3nOPSipxfwfN/lOUsl80UzYMBosyBHrM=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Cross-platform API testing client for humans. Painlessly test REST, GraphQL, and HTTP APIs.";
> +    homepage = "https://github.com/httpie/desktop";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ luftmensch-luftmensch ];

```suggestion
    maintainers = with maintainers; [ luftmensch-luftmensch ];
    mainProgram = "httpie-desktop";
```
