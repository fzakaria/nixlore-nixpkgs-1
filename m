From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-runner: init at 3.0.4
Date: Thu, 05 Dec 2024 13:09:52 +0000
Message-ID: <348382.rc1871359059@nixpkgs.nixlore.dev>
In-Reply-To: <348382.patch.5c10c263009e@nixpkgs.nixlore.dev>
References: <348382@nixpkgs.nixlore.dev> <348382.patch.5c10c263009e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348382#discussion_r1871359059
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-runner/package.nix b/pkgs/by-name/je/jetbrains-runner/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A Krunner Plugin which allows you to open your recent JetBrains projects";
> +    homepage = "https://github.com/alex1701c/JetBrainsRunner";
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];
> +    license = lib.licenses.lgpl3;

```suggestion
    license = lib.licenses.lgpl3Only;
```
