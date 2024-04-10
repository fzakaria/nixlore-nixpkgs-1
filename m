From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playit: init at 0.15.26
Date: Wed, 10 Apr 2024 11:39:02 +0000
Message-ID: <294103.rc1559288525@nixpkgs.nixlore.dev>
In-Reply-To: <294103.patch.2dc5b3f3b60d@nixpkgs.nixlore.dev>
References: <294103@nixpkgs.nixlore.dev> <294103.patch.2dc5b3f3b60d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294103#discussion_r1559288525
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "The playit program";

```suggestion
    description = "Program for playit, a global proxy to run an online game server";
```
