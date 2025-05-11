From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] direwolf: refactor; direwolf-unstable: init at 1.7-unstable-2025-04-29
Date: Sun, 11 May 2025 21:13:05 +0000
Message-ID: <406106.rc2083622837@nixpkgs.nixlore.dev>
In-Reply-To: <406106.rc2083512358@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev> <406106.rc2083512358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106#discussion_r2083622837
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +(direwolf.override {
> +  inherit hamlibSupport gpsdSupport extraScripts;
> +}).overrideAttrs
> +  (finalAttrs: {
> +    # Next version is 1.8
> +    version = "1.8-unstable-2025-04-29";

I'm not sure we should be adding unstable package versions to nixpkgs at all - this seems like a NUR thing.
