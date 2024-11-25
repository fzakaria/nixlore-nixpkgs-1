From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-lc: init at 1.39.0
Date: Mon, 25 Nov 2024 20:49:57 +0000
Message-ID: <356628.rc1857329004@nixpkgs.nixlore.dev>
In-Reply-To: <356628.patch.36a73cab5004@nixpkgs.nixlore.dev>
References: <356628@nixpkgs.nixlore.dev> <356628.patch.36a73cab5004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356628#discussion_r1857329004
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  overrideSDK,
> +  cmakeMinimal,
> +  fetchFromGitHub,
> +  ninja,
> +  testers,
> +  aws-lc,
> +  useSharedLibraries ? !stdenv.targetPlatform.isStatic,
> +  ...

```suggestion
```
