From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scenedetect: init at 0.6.6
Date: Thu, 24 Apr 2025 23:08:32 +0000
Message-ID: <401450.rc2059359457@nixpkgs.nixlore.dev>
In-Reply-To: <401450.patch.129f88a7d5d8@nixpkgs.nixlore.dev>
References: <401450@nixpkgs.nixlore.dev> <401450.patch.129f88a7d5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401450#discussion_r2059359457
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scenedetect/default.nix b/pkgs/development/python-modules/scenedetect/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  platformdirs,
> +  tqdm,
> +}:
> +let
> +  testsResources = fetchFromGitHub {
> +    owner = "Breakthrough";
> +    repo = "PySceneDetect";
> +    rev = "resources";

```suggestion
    rev = "94389267a344785643980a2e0bb18179dcca01d3"; # resources branch
```
