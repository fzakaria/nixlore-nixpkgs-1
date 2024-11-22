From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lparchive2epub: init at 1.2.3
Date: Fri, 22 Nov 2024 12:33:23 +0000
Message-ID: <355068.rc1853846636@nixpkgs.nixlore.dev>
In-Reply-To: <355068.patch.6fa722d308a1@nixpkgs.nixlore.dev>
References: <355068@nixpkgs.nixlore.dev> <355068.patch.6fa722d308a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355068#discussion_r1853846636
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lp/lparchive2epub/package.nix b/pkgs/by-name/lp/lparchive2epub/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    aiohttp
> +  ];
> +
> +  meta = with lib; {
> +    description = "Transform any LP from lparchive into an epub document.";
> +    homepage = "https://github.com/Arwalk/lparchive2epub";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ nsnelson ];

```suggestion
  meta = {
    description = "Transform any LP from lparchive into an epub document";
    homepage = "https://github.com/Arwalk/lparchive2epub";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ nsnelson ];
```
