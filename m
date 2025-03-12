From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: init at 0.1.4
Date: Wed, 12 Mar 2025 15:55:19 +0000
Message-ID: <382902.rc1991810865@nixpkgs.nixlore.dev>
In-Reply-To: <382902.patch.0012df53404c@nixpkgs.nixlore.dev>
References: <382902@nixpkgs.nixlore.dev> <382902.patch.0012df53404c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382902#discussion_r1991810865
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      onnimonni
> +      remko
> +    ];
> +    mainProgram = "age-plugin-se";
> +    platforms = lib.platforms.darwin;
> +    inherit (swift.meta);

```suggestion
```
Other change to `meta.platforms` looks good, thank you.
