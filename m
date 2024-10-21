From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] florist: init at 24.2
Date: Mon, 21 Oct 2024 16:17:45 +0000
Message-ID: <350193.rc1809117891@nixpkgs.nixlore.dev>
In-Reply-To: <350193.patch.bdef0396f569@nixpkgs.nixlore.dev>
References: <350193@nixpkgs.nixlore.dev> <350193.patch.bdef0396f569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350193#discussion_r1809117891
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/florist/package.nix b/pkgs/by-name/fl/florist/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    description = "Posix Ada Bindings";
> +    homepage = "https://github.com/adacore/florist";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ lutzberger ];
> +    platforms = lib.platforms.linux;
> +  };
> +

```suggestion
```
