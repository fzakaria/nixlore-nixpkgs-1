From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delsum: init at 1.0.0
Date: Fri, 20 Jun 2025 16:23:29 +0000
Message-ID: <418463.rc2159336494@nixpkgs.nixlore.dev>
In-Reply-To: <418463.patch.53156aa1f89b@nixpkgs.nixlore.dev>
References: <418463@nixpkgs.nixlore.dev> <418463.patch.53156aa1f89b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418463#discussion_r2159336494
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delsum/package.nix b/pkgs/by-name/de/delsum/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    gf2x
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/8051Enthusiast/delsum";
> +    description = "A reverse engineer's checksum toolbox";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ timschumi ];

```suggestion
  meta = {
    homepage = "https://github.com/8051Enthusiast/delsum";
    description = "Reverse engineer's checksum toolbox";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ timschumi ];
```
