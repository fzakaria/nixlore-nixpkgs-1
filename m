From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] lmt: init at 0-unstable-2021-04-21
Date: Thu, 31 Jul 2025 05:28:18 +0000
Message-ID: <412354.rc2244384839@nixpkgs.nixlore.dev>
In-Reply-To: <412354@nixpkgs.nixlore.dev>
References: <412354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412354#discussion_r2244384839
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmt/package.nix b/pkgs/by-name/lm/lmt/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    description = "Extract code from literate markdown files";
> +    homepage = "https://github.com/driusan/lmt";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      DPDmancul
> +    ];
> +    mainProgram = "lmt";
> +    platforms = lib.platforms.all;

```suggestion
```
