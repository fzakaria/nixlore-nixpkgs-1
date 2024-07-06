From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add hornwall
Date: Sat, 06 Jul 2024 09:54:18 +0000
Message-ID: <316834.rc1667340733@nixpkgs.nixlore.dev>
In-Reply-To: <316834.patch.bf973783aeac@nixpkgs.nixlore.dev>
References: <316834@nixpkgs.nixlore.dev> <316834.patch.bf973783aeac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316834#discussion_r1667340733
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/beyond-identity/default.nix b/pkgs/tools/security/beyond-identity/default.nix
> @@ -13,7 +13,7 @@ let
>      downloadPage = "https://app.byndid.com/downloads";
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.unfree;
> -    maintainers = with maintainers; [ klden ];
> +    maintainers = with maintainers; [ klden hornwall];

```suggestion
    maintainers = with maintainers; [ klden hornwall ];
```
