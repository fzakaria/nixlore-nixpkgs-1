From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cook-cli: init at 0.7.1
Date: Sat, 13 Jan 2024 00:12:13 +0000
Message-ID: <280610.rc1451044049@nixpkgs.nixlore.dev>
In-Reply-To: <280610.patch.c4ff7f4c1690@nixpkgs.nixlore.dev>
References: <280610@nixpkgs.nixlore.dev> <280610.patch.c4ff7f4c1690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280610#discussion_r1451044049
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      mv public/ $out
> +      runHook postInstall
> +    '';
> +  };
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/cooklang/cookcli/releases/tag/v${version}";
> +    description = "Command line program which provides a suite of tools to create shopping lists and maintain recipes.";

Since you're providing a GUI as well:
```suggestion
    description = "A suite of tools to create shopping lists and maintain recipes";
```
