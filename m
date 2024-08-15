From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Thu, 15 Aug 2024 12:55:15 +0000
Message-ID: <285941.rc1718365118@nixpkgs.nixlore.dev>
In-Reply-To: <285941.patch.c5a292736465@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev> <285941.patch.c5a292736465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#discussion_r1718365118
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/4/mono/make-deps.nix b/pkgs/development/tools/godot/4/mono/make-deps.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nugetDeps = null;
> +  nugetSource = null;
> +  nugetConfig = null;
> +
> +  shouldConfigureNuget = false;
> +
> +  outputs = [ "out" ];
> +  buildPhase = " ";

```suggestion
  buildPhase = " ";
```
runHooks are missing. Try:

> dontBuild = true;
