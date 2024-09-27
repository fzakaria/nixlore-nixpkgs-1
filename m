From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlock: init at 1.0.0
Date: Fri, 27 Sep 2024 17:31:30 +0000
Message-ID: <344896.rc1778942647@nixpkgs.nixlore.dev>
In-Reply-To: <344896.patch.c6e762d37c9d@nixpkgs.nixlore.dev>
References: <344896@nixpkgs.nixlore.dev> <344896.patch.c6e762d37c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344896#discussion_r1778942647
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlock/package.nix b/pkgs/by-name/tl/tlock/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/eklairs/tlock/tlock-internal/constants.VERSION=v${version}"
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
And edit the other attributes appropriately. (e.g. `licenses` -> `lib.licenses`)
