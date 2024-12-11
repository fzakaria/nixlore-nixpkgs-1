From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/team-list: establish the gnome circle team
Date: Wed, 11 Dec 2024 09:44:58 +0000
Message-ID: <364181.rc1879725420@nixpkgs.nixlore.dev>
In-Reply-To: <364181.patch.b52f2aeaebe6@nixpkgs.nixlore.dev>
References: <364181@nixpkgs.nixlore.dev> <364181.patch.b52f2aeaebe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364181#discussion_r1879725420
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -452,6 +452,15 @@ with lib.maintainers;
> [...]
>    };
>  
> +  gnome-circle = {
> +    members = [
> +      aleksana
> +      getchoo
> +    ];
> +    scope = "Maintain GNOME circle applications.";

```suggestion
    scope = "Maintain GNOME Circle applications.";
```
