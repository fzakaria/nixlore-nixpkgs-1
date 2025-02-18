From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remotegamepad: init at 0-unstable-2025-03-27
Date: Tue, 18 Feb 2025 17:31:26 +0000
Message-ID: <378852.rc1960198716@nixpkgs.nixlore.dev>
In-Reply-To: <378852.patch.ff4d030ee096@nixpkgs.nixlore.dev>
References: <378852@nixpkgs.nixlore.dev> <378852.patch.ff4d030ee096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378852#discussion_r1960198716
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remotegamepad/package.nix b/pkgs/by-name/re/remotegamepad/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  meta = {
> +    description = "Use your phone as a gamepad for your PC";
> +    homepage = "https://remotegamepad.com/";
> +    license = lib.licenses.unfree;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [ astronaut0212 ];
> +  };

```suggestion
    mainProgram = "remotegamepad";
  };
```
Since `bin/remotegamepad` exists.
