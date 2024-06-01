From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspeedcube: init at 1.0.6
Date: Sat, 01 Jun 2024 19:46:37 +0000
Message-ID: <307226.rc1623273132@nixpkgs.nixlore.dev>
In-Reply-To: <307226.patch.3123ed5324e9@nixpkgs.nixlore.dev>
References: <307226@nixpkgs.nixlore.dev> <307226.patch.3123ed5324e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307226#discussion_r1623273132
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperspeedcube/package.nix b/pkgs/by-name/hy/hyperspeedcube/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +      --add-needed ${libGL}/lib/libEGL.so.1 \
> +      $out/bin/hyperspeedcube
> +    wrapProgram $out/bin/hyperspeedcube --set WAYLAND_DISPLAY "" --set XDG_SESSION_TYPE ""
> +    touch $out/bin/nonportable
> +  '';
> +
> +  meta = {
> +    description = "Hyperspeedcube is a 3D and 4D Rubik's cube simulator.";

[nixos.org/manual/nixpkgs/unstable/#var-meta-description](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description)

> Don’t include a period at the end.
```suggestion
    description = "Hyperspeedcube is a 3D and 4D Rubik's cube simulator";
```
