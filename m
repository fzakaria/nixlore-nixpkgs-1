From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] trak: init at 0.0.5
Date: Wed, 17 Apr 2024 23:32:40 +0000
Message-ID: <304910.rc1569669716@nixpkgs.nixlore.dev>
In-Reply-To: <304910.patch.18c0dc279259@nixpkgs.nixlore.dev>
References: <304910@nixpkgs.nixlore.dev> <304910.patch.18c0dc279259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304910#discussion_r1569669716
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trak/package.nix b/pkgs/by-name/tr/trak/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  build-system = [ python3Packages.poetry-core ];
> +
> +  meta = with lib; {
> +    description = "Keep a record of the time you dedicate to your projects.";
> +    homepage = "https://github.com/lcfd/trak";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ buurro ];

```suggestion
    license = lib.licenses.agpl3Only;
    maintainers = with lib.maintainers; [ buurro ];
```
