From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poptracker: init at 0.25.7
Date: Tue, 16 Jan 2024 05:26:10 +0000
Message-ID: <280039.rc1452941347@nixpkgs.nixlore.dev>
In-Reply-To: <280039.patch.33182b1d7316@nixpkgs.nixlore.dev>
References: <280039@nixpkgs.nixlore.dev> <280039.patch.33182b1d7316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280039#discussion_r1452941347
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    description = "Scriptable tracker for randomized games";
> +    longDescription = ''
> +      Universal, scriptable randomizer tracking solution that is open source. Supports auto-tracking.
> +
> +      PopTracker packs should be placed in `~/PopTracker/packs` or `./packs`.
> +    '';
> +    homepage = "https://github.com/black-sliver/PopTracker";
> +    changelog = "https://github.com/black-sliver/PopTracker/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/black-sliver/PopTracker/releases/tag/v${finalAttrs.version}";
```
