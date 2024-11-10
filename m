From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codd: init at 0.1.6
Date: Sun, 10 Nov 2024 14:32:52 +0000
Message-ID: <338660.rc1835710347@nixpkgs.nixlore.dev>
In-Reply-To: <338660.patch.acb70104dd9e@nixpkgs.nixlore.dev>
References: <338660@nixpkgs.nixlore.dev> <338660.patch.acb70104dd9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338660#discussion_r1835710347
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codd/generated.nix b/pkgs/by-name/co/codd/generated.nix
> @@ -0,0 +1,113 @@
> [...]
> +  testFlags = [
> +    "--skip"
> +    "/DbDependentSpecs/"
> +    "--skip"
> +    "/SystemResourcesSpecs/"
> +  ];
> +
> +  description = "CLI tool that applies plain postgres SQL migrations atomically with strong and automatic cross-environment schema equality checks";

```suggestion
  description = "CLI tool that applies postgres SQL migrations atomically with schema equality checks";
```
