From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle-dependency-tree-diff: init at 1.2.1
Date: Sat, 26 Apr 2025 16:24:41 +0000
Message-ID: <394440.rc2061471069@nixpkgs.nixlore.dev>
In-Reply-To: <394440.rc2061377213@nixpkgs.nixlore.dev>
References: <394440@nixpkgs.nixlore.dev> <394440.rc2061377213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394440#discussion_r2061471069
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradle-dependency-tree-diff/package.nix b/pkgs/by-name/gr/gradle-dependency-tree-diff/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  gradleBuildTask = "build";
> +  doCheck = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share/dependency-tree-diff}
> +    cp build/dependency-tree-diff.jar $out/share/dependency-tree-diff

Thanks, fixed
