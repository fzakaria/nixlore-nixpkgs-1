From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper-bridge-manager: init 0.12.0
Date: Tue, 23 Jul 2024 16:25:04 +0000
Message-ID: <329443.rc1688358285@nixpkgs.nixlore.dev>
In-Reply-To: <329443.patch.55ce6e0bb5a5@nixpkgs.nixlore.dev>
References: <329443@nixpkgs.nixlore.dev> <329443.patch.55ce6e0bb5a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329443#discussion_r1688358285
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper-bridge-manager/package.nix b/pkgs/by-name/be/beeper-bridge-manager/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Tool for running self-hosted bridges with the Beeper Matrix server. ";
> +    homepage = "https://github.com/beeper/bridge-manager";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ heywoodlh ];
> +    mainProgram = "bbctl";
> +  };

```suggestion
    changelog = "https://github.com/beeper/bridge-manager/releases/tag/v{version}";
  };
```
