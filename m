From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mvnd: init at 1.0.2
Date: Sun, 03 Nov 2024 19:11:29 +0000
Message-ID: <337151.rc1827047410@nixpkgs.nixlore.dev>
In-Reply-To: <337151.patch.d64c6bdc876c@nixpkgs.nixlore.dev>
References: <337151@nixpkgs.nixlore.dev> <337151.patch.d64c6bdc876c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337151#discussion_r1827047410
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvnd/package.nix b/pkgs/by-name/mv/mvnd/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "The Apache Maven Daemon";
> +    homepage = "https://maven.apache.org/";
> +    license = licenses.asl20;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ nathanregner ];

```suggestion
  meta = {
    description = "Apache Maven Daemon";
    homepage = "https://maven.apache.org/";
    license = lib.licenses.asl20;
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ nathanregner ];
```
