From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyemu: init at 3.0.0
Date: Sat, 19 Apr 2025 12:37:21 +0000
Message-ID: <397942.rc2051467921@nixpkgs.nixlore.dev>
In-Reply-To: <397942.patch.43e519b0e0f4@nixpkgs.nixlore.dev>
References: <397942@nixpkgs.nixlore.dev> <397942.patch.43e519b0e0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397942#discussion_r2051467921
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skyemu/package.nix b/pkgs/by-name/sk/skyemu/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Low level GameBoy, GameBoy Color, Game Boy Advance, and DS emulator";
> +    homepage = "https://github.com/skylersaleh/SkyEmu";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ liberodark ];
> +    mainProgram = "SkyEmu";

```suggestion
    mainProgram = "SkyEmu";
    platforms = with lib.platforms; unix ++ windows;
```
