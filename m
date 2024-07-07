From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-autoshare: init at 1.0.0b6
Date: Sun, 07 Jul 2024 21:34:04 +0000
Message-ID: <310093.rc1667768897@nixpkgs.nixlore.dev>
In-Reply-To: <310093.patch.2ac5ea7729f4@nixpkgs.nixlore.dev>
References: <310093@nixpkgs.nixlore.dev> <310093.patch.2ac5ea7729f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310093#discussion_r1667768897
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-autoshare/package.nix b/pkgs/by-name/gi/git-autoshare/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  dependencies = with python3Packages; [ appdirs click pyyaml ];
> +
> +  # Tests require network
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/acsone/git-autoshare/releases/tag/${version}";
> +    description = "A git clone wrapper that automatically uses --reference to save disk space and download time.";

```suggestion
    description = "Git clone wrapper that automatically uses --reference to save disk space and download time.";
```
from the [meta attributes](https://github.com/NixOS/nixpkgs/tree/dc13fa9f319bae97dcfdf6a894bb324c0cfb594d/pkgs#meta-attributes) section of the contributing guide

> meta.description must:
>   - Be short, just one sentence.
>   - Be capitalized.
>   - ***Not start with the definite or an indefinite article.***
