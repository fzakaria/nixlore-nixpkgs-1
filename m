From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] diversion-cli: init at 0.7.195
Date: Tue, 28 Jan 2025 21:16:58 +0000
Message-ID: <372202.rc1932869047@nixpkgs.nixlore.dev>
In-Reply-To: <372202.patch.d7c516c65392@nixpkgs.nixlore.dev>
References: <372202@nixpkgs.nixlore.dev> <372202.patch.d7c516c65392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372202#discussion_r1932869047
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diversion-cli/package.nix b/pkgs/by-name/di/diversion-cli/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    export PATH="$out/bin:$PATH"
> +  '';
> +
> +  # nix-shell maintainers/scripts/update.nix --argstr package diversion-cli
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "The official CLI to work with Diversion repositories.";

```suggestion
    description = "Official CLI to work with Diversion repositories";
```
