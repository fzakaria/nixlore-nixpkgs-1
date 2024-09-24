From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] teams: create the Xen Project Team and rename instances of `Xen` to `Xen Project`.
Date: Tue, 24 Sep 2024 22:12:21 +0000
Message-ID: <344314.rc1774151345@nixpkgs.nixlore.dev>
In-Reply-To: <344314.patch.652427a9f3fc@nixpkgs.nixlore.dev>
References: <344314@nixpkgs.nixlore.dev> <344314.patch.652427a9f3fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344314#discussion_r1774151345
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -1022,6 +1022,18 @@ with lib.maintainers;
>      shortName = "WDZ GmbH";
>    };
>  
> +  xen = {
> +    members = [
> +      hehongbo
> +      lach
> +      rayne

```suggestion
      rane
```
