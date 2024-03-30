From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astartectl: init at 23.5.0
Date: Sat, 30 Mar 2024 17:16:36 +0000
Message-ID: <300258.rc1545464126@nixpkgs.nixlore.dev>
In-Reply-To: <300258.patch.951378b00f75@nixpkgs.nixlore.dev>
References: <300258@nixpkgs.nixlore.dev> <300258.patch.951378b00f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300258#discussion_r1545464126
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astartectl/package.nix b/pkgs/by-name/as/astartectl/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/astarte-platform/astartectl";
> +    description = "Astarte command line client utility";
> +    license = licenses.asl20;
> +    mainProgram = "astartectl";
> +    maintainers = with maintainers; [ noaccos ];
> +    platforms = platforms.all;

```suggestion
```

Do not set it when using buildGoModule
