From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] deej: init at 0.9.10
Date: Sat, 04 Jan 2025 16:54:20 +0000
Message-ID: <298188.rc1903125321@nixpkgs.nixlore.dev>
In-Reply-To: <298188.patch.eabf4dfe2d4a@nixpkgs.nixlore.dev>
References: <298188@nixpkgs.nixlore.dev> <298188.patch.eabf4dfe2d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298188#discussion_r1903125321
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deej/package.nix b/pkgs/by-name/de/deej/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    '';
> +
> +    homepage = "https://github.com/omriharel/deej";
> +    maintainers = with maintainers; [ lzszt ];
> +    license = licenses.mit;
> +
> +    mainProgram = "deej";
> +  };

```suggestion
  meta = {
    description = "An open-source hardware volume mixer";
    longDescription = ''
      deej is an open-source hardware volume mixer for Windows and Linux PCs.
      It lets you use real-life sliders (like a DJ!) to seamlessly control the volumes
      of different apps (such as your music player, the game you're playing and your voice
      chat session) without having to stop what you're doing.
    '';

    homepage = "https://github.com/omriharel/deej";
    maintainers = with lib.maintainers; [ lzszt ];
    license = lib.licenses.mit;
    
    mainProgram = "deej";
  };
```
