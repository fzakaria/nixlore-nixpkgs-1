From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaffshiv: init at 0-unstable-2024-08-30
Date: Mon, 14 Oct 2024 07:28:59 +0000
Message-ID: <348180.rc1798894428@nixpkgs.nixlore.dev>
In-Reply-To: <348180.patch.548654ce32ba@nixpkgs.nixlore.dev>
References: <348180@nixpkgs.nixlore.dev> <348180.patch.548654ce32ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348180#discussion_r1798894428
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaffshiv/package.nix b/pkgs/by-name/ya/yaffshiv/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    install -D -m755 src/yaffshiv $out/bin/yaffshiv
> +  '';
> +
> +  meta = {
> +    description = "A simple YAFFS file system parser and extractor";
> +    homepage = "https://github.com/devttys0/yaffshiv";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ sgo ];

```suggestion
    maintainers = with lib.maintainers; [ sgo ];
    mainProgram = "yaffshiv";
```
