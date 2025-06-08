From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle-dependency-tree-diff: init at 1.2.1
Date: Sun, 08 Jun 2025 12:00:15 +0000
Message-ID: <394440.rc2134656860@nixpkgs.nixlore.dev>
In-Reply-To: <394440.rc2134592963@nixpkgs.nixlore.dev>
References: <394440@nixpkgs.nixlore.dev> <394440.rc2134592963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394440#discussion_r2134656860
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradle-dependency-tree-diff/package.nix b/pkgs/by-name/gr/gradle-dependency-tree-diff/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "An intelligent diff tool for the output of Gradle's dependencies task";

Thanks, fixed!
