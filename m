From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dedup-darwin: init at 0.0.6
Date: Fri, 28 Feb 2025 21:33:21 +0000
Message-ID: <385897.rc1976032372@nixpkgs.nixlore.dev>
In-Reply-To: <385897.patch.a09de6a90256@nixpkgs.nixlore.dev>
References: <385897@nixpkgs.nixlore.dev> <385897.patch.a09de6a90256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385897#discussion_r1976032372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dedup-darwin/package.nix b/pkgs/by-name/de/dedup-darwin/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    homepage = "https://github.com/ttkb-oss/dedup";
> +    license = lib.licenses.bsd2;
> +    maintainers = [ lib.maintainers.matteopacini ];
> +    platforms = lib.platforms.darwin;
> +    mainProgram = "dedup";
> +  };
> +
> +})

```suggestion
  };
})
```
