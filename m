From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle-dependency-tree-diff: init at 1.2.1
Date: Sun, 08 Jun 2025 10:04:23 +0000
Message-ID: <394440.rc2134592963@nixpkgs.nixlore.dev>
In-Reply-To: <394440.patch.562ce9384457@nixpkgs.nixlore.dev>
References: <394440@nixpkgs.nixlore.dev> <394440.patch.562ce9384457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394440#discussion_r2134592963
X-GitHub-Login: GaetanLepage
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

```suggestion
    description = "Intelligent diff tool for the output of Gradle's dependencies task";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
