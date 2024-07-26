From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g4music: 3.7.2 -> 3.8 and rename package to gapless
Date: Fri, 26 Jul 2024 02:14:50 +0000
Message-ID: <330019.rc1692407793@nixpkgs.nixlore.dev>
In-Reply-To: <330019.patch.dd4feba20555@nixpkgs.nixlore.dev>
References: <330019@nixpkgs.nixlore.dev> <330019.patch.dd4feba20555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330019#discussion_r1692407793
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -460,6 +460,7 @@ mapAliases ({
>  
>    ### G ###
>  
> +  g4music = throw "'g4music' has been renamed to 'gapless'";

```suggestion
  g4music = "gapless";
```
