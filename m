From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plant-it: init at 0.10.0
Date: Sun, 11 May 2025 13:05:14 +0000
Message-ID: <404158.rc2083519455@nixpkgs.nixlore.dev>
In-Reply-To: <404158.patch.2aa307ab83b0@nixpkgs.nixlore.dev>
References: <404158@nixpkgs.nixlore.dev> <404158.patch.2aa307ab83b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404158#discussion_r2083519455
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plant-it-frontend/package.nix b/pkgs/by-name/pl/plant-it-frontend/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  targetFlutterPlatform = "web";
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = plant-it.meta // {
> +    description = "Frontend for Plant It.";

```suggestion
    description = "Frontend for Plant It";
```
Please review the requirements for the [meta.description](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description) attribute. No trailing punctuation is permitted.
