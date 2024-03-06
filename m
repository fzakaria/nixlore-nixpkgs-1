From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] silverbullet: init at 0.7.6
Date: Wed, 06 Mar 2024 14:54:18 +0000
Message-ID: <291346.rc1514623073@nixpkgs.nixlore.dev>
In-Reply-To: <291346.patch.7238c4766920@nixpkgs.nixlore.dev>
References: <291346@nixpkgs.nixlore.dev> <291346.patch.7238c4766920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291346#discussion_r1514623073
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    meta = with lib; {
> +      changelog = "https://github.com/silverbulletmd/silverbullet/blob/${finalAttrs.version}/website/CHANGELOG.md";
> +      description = "An open-source, self-hosted, offline-capable Personal Knowledge Management (PKM) web application";
> +      homepage = "https://silverbullet.md";
> +      license = licenses.mit;
> +      maintainers = with lib.maintainers; [ aorith ];
> +      mainProgram = "silverbullet";
> +      platforms = platforms.unix;

```suggestion
      inherit (deno.meta) platforms;
```

looks more accurate.
