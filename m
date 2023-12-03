From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zammad: 5.1.4 -> 6.1.0
Date: Sun, 03 Dec 2023 18:34:01 +0000
Message-ID: <269469.rc1413178436@nixpkgs.nixlore.dev>
In-Reply-To: <269469.patch.531fa59187c9@nixpkgs.nixlore.dev>
References: <269469@nixpkgs.nixlore.dev> <269469.patch.531fa59187c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269469#discussion_r1413178436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zammad.nix b/nixos/tests/zammad.nix
> @@ -4,7 +4,7 @@ import ./make-test-python.nix (
>    {
>      name = "zammad";
>  
> -    meta.maintainers = with lib.maintainers; [ garbas taeer n0emis ];
> +    meta.maintainers = with lib.maintainers; [ garbas taeer n0emis netali ];

```suggestion
    meta.maintainers = with lib.maintainers; [ garbas taeer netali ];
```
lets match them with the module
