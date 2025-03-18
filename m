From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-ttf: init at 3.2.0, maintainers: add charain
Date: Tue, 18 Mar 2025 07:26:58 +0000
Message-ID: <390310.rc2000371135@nixpkgs.nixlore.dev>
In-Reply-To: <390310.patch.27dfabde2abc@nixpkgs.nixlore.dev>
References: <390310@nixpkgs.nixlore.dev> <390310.patch.27dfabde2abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390310#discussion_r2000371135
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-ttf/package.nix b/pkgs/by-name/sd/sdl3-ttf/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    glib
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "SDLTTF_STRICT" true)
> +    (lib.cmakeBool "SDLTTF_HARFBUZZ" true)
> +
> +    # disable plutosvg

```suggestion
    # disable plutosvg (not in nixpkgs)
```
