From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] infisical: set official infisical team as maintainers
Date: Thu, 02 May 2024 14:11:30 +0000
Message-ID: <305931.rc1587708807@nixpkgs.nixlore.dev>
In-Reply-To: <305931.patch.bfe5c0c4df03@nixpkgs.nixlore.dev>
References: <305931@nixpkgs.nixlore.dev> <305931.patch.bfe5c0c4df03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305931#discussion_r1587708807
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -467,6 +467,14 @@ with lib.maintainers; {
>      shortName = "Home Assistant";
>    };
>  
> +  infisical = {
> +    members = [
> +      akhilmhdh
> +    ];
> +    scope = "Maintain Infisical.";

```suggestion
    scope = "Maintain Infisical";
```
