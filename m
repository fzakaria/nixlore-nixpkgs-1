From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpi-agent: init at 1.11
Date: Fri, 20 Dec 2024 09:00:45 +0000
Message-ID: <361746.rc1893659761@nixpkgs.nixlore.dev>
In-Reply-To: <361746.patch.0cf1b130260d@nixpkgs.nixlore.dev>
References: <361746@nixpkgs.nixlore.dev> <361746.patch.0cf1b130260d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361746#discussion_r1893659761
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glpi-agent/package.nix b/pkgs/by-name/gl/glpi-agent/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    changelog = "https://github.com/glpi-project/glpi-agent/releases/tag/${src.tag}";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ liberodark ];
> +    badPlatforms = [
> +      # I don't have mac to try this build.
> +      lib.systems.inspect.patterns.isDarwin
> +    ];
> +    mainProgram = "glpi-agent";

```suggestion
    mainProgram = "GLPI-Agent";
```
