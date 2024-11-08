From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logpipe: init at 0.0.5
Date: Fri, 08 Nov 2024 08:17:41 +0000
Message-ID: <304596.rc1833909883@nixpkgs.nixlore.dev>
In-Reply-To: <304596.patch.9e77f8c28903@nixpkgs.nixlore.dev>
References: <304596@nixpkgs.nixlore.dev> <304596.patch.9e77f8c28903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304596#discussion_r1833909883
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logpipe/package.nix b/pkgs/by-name/lo/logpipe/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  '';
> +  forceEmptyCache = true;
> +
> +  # dontNpmInstall = true;
> +  dontNpmBuild = true;
> +
> +  meta = with lib; {
> +    description = "Inspect your logs";

```suggestion
    description = "Web UI for development logs";
```
