From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sat, 07 Jun 2025 05:52:20 +0000
Message-ID: <404045.rc2133425510@nixpkgs.nixlore.dev>
In-Reply-To: <404045.patch.4c1ec45e5abf@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.patch.4c1ec45e5abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2133425510
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/adjust-sound-volume/default.nix b/pkgs/games/anki/addons/adjust-sound-volume/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = "adjust-sound-volume";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-6reIUz+tHKd4KQpuofLa/tIL5lCloj3yODZ8Cz29jFU=";
> +  };
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "Adds a new menu item for adjusting the sound volume";
> +    homepage = "https://github.com/lambdadog/passfail2";

```suggestion
    homepage = "https://github.com/mnogu/adjust-sound-volume";
```
