From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: add README.md
Date: Wed, 28 Aug 2024 12:07:01 +0000
Message-ID: <337917.rc1734558284@nixpkgs.nixlore.dev>
In-Reply-To: <337917.patch.5ce85be993e3@nixpkgs.nixlore.dev>
References: <337917@nixpkgs.nixlore.dev> <337917.patch.5ce85be993e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337917#discussion_r1734558284
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/README.md b/pkgs/applications/emulators/retroarch/README.md
> @@ -0,0 +1,68 @@
> [...]
> +Just run:
> +
> +```console
> +# From the root of your nixpkgs directory
> +./pkgs/applications/emulators/retroarch/update_cores.nix
> +```
> +
> +Keep in mind that thanks to the huge amount of cores that we have, it is

```suggestion
Keep in mind that because of the huge amount of cores that we package here, it is
```

Same here (yes I am reviewing from the EOF).
