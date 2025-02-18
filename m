From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remotegamepad: init at 0-unstable-2025-03-27
Date: Tue, 18 Feb 2025 17:24:25 +0000
Message-ID: <378852.rc1960186766@nixpkgs.nixlore.dev>
In-Reply-To: <378852.patch.ff4d030ee096@nixpkgs.nixlore.dev>
References: <378852@nixpkgs.nixlore.dev> <378852.patch.ff4d030ee096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378852#discussion_r1960186766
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
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
```

This part should be added when the package is patched from a binary tarball.
