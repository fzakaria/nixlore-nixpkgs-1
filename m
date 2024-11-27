From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parca: init at 0.22.0
Date: Wed, 27 Nov 2024 17:45:39 +0000
Message-ID: <359635.rc1861055390@nixpkgs.nixlore.dev>
In-Reply-To: <359635.patch.445e5f83d472@nixpkgs.nixlore.dev>
References: <359635@nixpkgs.nixlore.dev> <359635.patch.445e5f83d472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359635#discussion_r1861055390
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parca/package.nix b/pkgs/by-name/pa/parca/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      mv packages/app/web/build $out/share/parca/ui
> +      runHook postInstall
> +    '';
> +  };
> +in
> +
> +buildGoModule rec {
> +  inherit version parca-src;

```suggestion
  inherit version;
```
