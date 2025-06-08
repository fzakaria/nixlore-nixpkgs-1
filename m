From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/kutt: init module
Date: Sun, 08 Jun 2025 16:47:26 +0000
Message-ID: <415055.rc2134765974@nixpkgs.nixlore.dev>
In-Reply-To: <415055.patch.a3ea2d87e74c@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev> <415055.patch.a3ea2d87e74c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055#discussion_r2134765974
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kutt.nix b/nixos/modules/services/web-apps/kutt.nix
> @@ -0,0 +1,203 @@
> [...]
> +
> +    npmDepsHash = "sha256-6TCPP8CNcDfVYFt0/dkL/TZ/H2ATJJDCbx8LiGCEvsc=";
> +
> +    dontNpmBuild = true;
> +    npmPackFlags = [ "--ignore-scripts" ];
> +
> +    meta = {
> +      description = "Free Modern URL Shortener.";

Description should not contain final punctuation 

```suggestion
      description = "Free modern URL shortener";
```
