From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: init at 5.16.1
Date: Wed, 18 Sep 2024 10:57:54 +0000
Message-ID: <338744.rc1764847314@nixpkgs.nixlore.dev>
In-Reply-To: <338744.patch.1e44a426213f@nixpkgs.nixlore.dev>
References: <338744@nixpkgs.nixlore.dev> <338744.patch.1e44a426213f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338744#discussion_r1764847314
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitify/package.nix b/pkgs/by-name/gi/gitify/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    homepage = "https://www.gitify.io/";
> +    changelog = "https://github.com/gitify-app/gitify/releases/tag/v${version}";
> +    description = "GitHub Notifications on your menu bar";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ pineapplehunter ];
> +    platforms = lib.platforms.all;
> +  };
> +}

```suggestion
})
```
