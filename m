From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Tue, 17 Jun 2025 18:31:08 +0000
Message-ID: <412029.rc2152915503@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#discussion_r2152915503
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json2kdl/package.nix b/pkgs/by-name/js/json2kdl/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    platforms = lib.platforms.all;
> +    maintainers = (
> +      with lib.maintainers;
> +      [
> +        feathecutie
> +        kiara
> +      ]
> +    );

```suggestion
    maintainers = with lib.maintainers; [
        feathecutie
        kiara
    ];
```
