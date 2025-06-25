From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spot-automata: init at 2.16.2
Date: Wed, 25 Jun 2025 05:29:26 +0000
Message-ID: <419673.rc2165815371@nixpkgs.nixlore.dev>
In-Reply-To: <419673.r2956651997@nixpkgs.nixlore.dev>
References: <419673@nixpkgs.nixlore.dev> <419673.r2956651997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419673#discussion_r2165815371
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spot-tools/package.nix b/pkgs/by-name/sp/spot-tools/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = {
> +    description = "C++/Python LTL and ω-automata manipulation library and tools";
> +    homepage = "https://spot.lre.epita.fr/";
> +    maintainers = [ lib.maintainers.astrobeastie ];
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.unix;
> +  };
> +}

```suggestion
})
```
