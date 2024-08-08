From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecrafters-cli: init at 34
Date: Thu, 08 Aug 2024 05:01:15 +0000
Message-ID: <332505.rc1708621030@nixpkgs.nixlore.dev>
In-Reply-To: <332505.patch.0d86ceca89a9@nixpkgs.nixlore.dev>
References: <332505@nixpkgs.nixlore.dev> <332505.patch.0d86ceca89a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332505#discussion_r1708621030
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2637,10 +2637,13 @@
> [...]
> +    email = "git@builditluc.eu";
>      github = "Builditluc";
>      githubId = 37375448;
> -    name = "Buildit";
> +    name = "Builditluc";
> +    keys = [{
> +      fingerprint = "FF16E475723B8C1E57A6B2569374074AE2D6F20E";
> +    }];

The nixfmt check fails and looking at other entries it seems this should be formatted as follows:
```suggestion
    keys = [ { fingerprint = "FF16E475723B8C1E57A6B2569374074AE2D6F20E"; } ];
```
