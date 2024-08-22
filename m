From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Thu, 22 Aug 2024 12:15:38 +0000
Message-ID: <329764.rc1726943825@nixpkgs.nixlore.dev>
In-Reply-To: <329764.patch.15274d3efe10@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev> <329764.patch.15274d3efe10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1726943825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Scanner CLI for SonarQube and SonarCloud";
> +    homepage = "https://github.com/SonarSource/sonar-scanner-cli";
> +    license = lib.licenses.lgpl3Only;
> +    mainProgram = "sonar-scanner";
> +    platforms = lib.platforms.all;

```suggestion
    inherit (jre.meta) platforms;
```
