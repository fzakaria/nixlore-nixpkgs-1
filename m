From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgt-calc: init at 1.13.0
Date: Sun, 27 Oct 2024 16:42:02 +0000
Message-ID: <344471.rc1818138366@nixpkgs.nixlore.dev>
In-Reply-To: <344471.patch.2ef17476baed@nixpkgs.nixlore.dev>
References: <344471@nixpkgs.nixlore.dev> <344471.patch.2ef17476baed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344471#discussion_r1818138366
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgt-calc/package.nix b/pkgs/by-name/cg/cgt-calc/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    ":"
> +    "${lib.getBin texliveSmall}/bin"
> +  ];
> +
> +  meta = with lib; {
> +    description = "UK capital gains tax calculator";
> +    homepage = "https://github.com/KapJI/capital-gains-calculator";
> +    license = with licenses; [ mit ];

```suggestion
    license = licenses.mit;
```
