From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxsuite-nlp: init at 0.7.1
Date: Tue, 10 Sep 2024 13:55:17 +0000
Message-ID: <340476.rc1752030443@nixpkgs.nixlore.dev>
In-Reply-To: <340476.patch.c3cc52fe6bd5@nixpkgs.nixlore.dev>
References: <340476@nixpkgs.nixlore.dev> <340476.patch.c3cc52fe6bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340476#discussion_r1752030443
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigenrand/package.nix b/pkgs/by-name/ei/eigenrand/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "bab2min";
> +    repo = "EigenRand";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-mrpkWIb6kfLvppmIfzhjF1/3m1zSd8XG1D07V6Zjlu0=";
> +  };
> +
> +  postPatch = ''
> +    # Avoid downloading googletest: we already have it.

```suggestion
  # Avoid downloading googletest: we already have it.
  postPatch = ''
```

Better to put comments outside when possible
