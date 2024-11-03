From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arouteserver: init at 1.23.1
Date: Sun, 03 Nov 2024 16:11:55 +0000
Message-ID: <353218.rc1827014970@nixpkgs.nixlore.dev>
In-Reply-To: <353218.patch.acb1661f74d5@nixpkgs.nixlore.dev>
References: <353218@nixpkgs.nixlore.dev> <353218.patch.acb1661f74d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353218#discussion_r1827014970
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aggregate6/default.nix b/pkgs/development/python-modules/aggregate6/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pythonImportsCheck = [ "aggregate6" ];
> +
> +  meta = {
> +    description = "IPv4 and IPv6 prefix aggregation tool";
> +    mainProgram = "aggregate6";
> +    homepage = "https://github.com/job/aggregate6";
> +    license = with lib.licenses; [ bsd2 ];
> +    maintainers = with lib.maintainers; [ marcel ];

```suggestion
    maintainers = lib.teams.wdz.members ++ (with lib.maintainers; [ marcel ]);
```
