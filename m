From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackit-cli: init at 0.1.0-prerelease.2
Date: Sat, 23 Mar 2024 16:48:04 +0000
Message-ID: <297245.rc1536660634@nixpkgs.nixlore.dev>
In-Reply-To: <297245.patch.971426ad4939@nixpkgs.nixlore.dev>
References: <297245@nixpkgs.nixlore.dev> <297245.patch.971426ad4939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297245#discussion_r1536660634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackit-cli/package.nix b/pkgs/by-name/st/stackit-cli/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A CLI to manage STACKIT cloud services";
> +    homepage = "https://github.com/stackitcloud/stackit-cli";
> +    changelog = "https://github.com/stackitcloud/stackit-cli/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ DerRockWolf ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```
that is the default for buildGoModule
