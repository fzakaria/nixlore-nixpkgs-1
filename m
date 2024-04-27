From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspeedcube: init at 1.0.6
Date: Sat, 27 Apr 2024 15:42:51 +0000
Message-ID: <307226.rc1581849278@nixpkgs.nixlore.dev>
In-Reply-To: <307226.r2026668521@nixpkgs.nixlore.dev>
References: <307226@nixpkgs.nixlore.dev> <307226.r2026668521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307226#discussion_r1581849278
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hyperspeedcube/default.nix b/pkgs/games/hyperspeedcube/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +      --add-needed ${libGL}/lib/libEGL.so.1 \
> +      $out/bin/hyperspeedcube
> +    wrapProgram $out/bin/hyperspeedcube --set WAYLAND_DISPLAY "" --set XDG_SESSION_TYPE ""
> +    touch $out/bin/nonportable
> +  '';
> +
> +  meta = with lib; {
> +    description = ''

```suggestion
    longDescription = ''
```

Also, write a short, one-line `description`  according to the guidelines.
