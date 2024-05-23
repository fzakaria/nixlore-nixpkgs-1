From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add aduh95
Date: Thu, 23 May 2024 15:01:32 +0000
Message-ID: <314017.rc1611863813@nixpkgs.nixlore.dev>
In-Reply-To: <314017.patch.d2cac0ee1bdb@nixpkgs.nixlore.dev>
References: <314017@nixpkgs.nixlore.dev> <314017.patch.d2cac0ee1bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314017#discussion_r1611863813
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -571,6 +571,15 @@
> [...]
> +    email = "duhamelantoine1995@gmail.com";
> +    github = "aduh95";
> +    githubId = 14309773;
> +    name = "Antoine du Hamel";
> +    keys = [{
> +      fingerprint = "C0D6 2484 39F1 D560 4AAF  FB40 21D9 00FF DB23 3756";
> +    }];
> +  }

This breaks eval since it's missing a semicolon here:
```suggestion
  };
```
