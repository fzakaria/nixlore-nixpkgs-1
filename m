From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/actual: init at 24.10.1
Date: Fri, 13 Dec 2024 09:24:38 +0000
Message-ID: <347825.rc1883621463@nixpkgs.nixlore.dev>
In-Reply-To: <347825.patch.3bbabb4932e2@nixpkgs.nixlore.dev>
References: <347825@nixpkgs.nixlore.dev> <347825.patch.3bbabb4932e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347825#discussion_r1883621463
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    inherit offlineCache;
> +    tests = nixosTests.actual;
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/firefly-iii/firefly-iii/releases/tag/v${version}";
> +    description = "A super fast privacy-focused app for managing your finances";

```suggestion
    changelog = "https://actualbudget.org/docs/releases";
    description = "Super fast privacy-focused app for managing your finances";
```
