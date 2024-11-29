From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Fri, 29 Nov 2024 23:08:44 +0000
Message-ID: <356622.rc1863985261@nixpkgs.nixlore.dev>
In-Reply-To: <356622.patch.f05b34d39c97@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev> <356622.patch.f05b34d39c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#discussion_r1863985261
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
> @@ -1,31 +1,124 @@
> [...]
> +    wrapGAppsHook3
> +  ];
> +
> +  #
> +  # upstream does not include setup.py
> +  #
> +  patchPhase = ''
> +    cat > setup.py <<EOF

```suggestion
    cat > setup.py <<"EOF"
```
