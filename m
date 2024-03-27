From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaymux: init at 1.0
Date: Wed, 27 Mar 2024 09:20:21 +0000
Message-ID: <299286.rc1540730664@nixpkgs.nixlore.dev>
In-Reply-To: <299286.patch.2814577954ad@nixpkgs.nixlore.dev>
References: <299286@nixpkgs.nixlore.dev> <299286.patch.2814577954ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299286#discussion_r1540730664
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaymux/package.nix b/pkgs/by-name/sw/swaymux/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    license = licenses.bsd3;
> +    longDescription = ''
> +      Swaymux allows the user to quickly navigate and administrate outputs, workspaces and containers in a tmux-style approach.
> +    '';
> +    mainProgram = "swaymux";
> +    maintainers = with maintainers; [ grimmauld ];
> +    platforms = platforms.linux;
> +  };

Fair enough, just FYI, here are the changes, 4 lines in total:

```suggestion
  meta = {
    changelog = "https://git.grimmauld.de/Grimmauld/swaymux/commits/branch/main";
    description = "A program to quickly navigate sway";
    homepage = "https://git.grimmauld.de/Grimmauld/swaymux";
    license = lib.licenses.bsd3;
    longDescription = ''
      Swaymux allows the user to quickly navigate and administrate outputs, workspaces and containers in a tmux-style approach.
    '';
    mainProgram = "swaymux";
    maintainers = with lib.maintainers; [ grimmauld ];
    platforms = lib.platforms.linux;
  };
```
