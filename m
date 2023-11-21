From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] hdrop: init at 0.2.4
Date: Tue, 21 Nov 2023 22:30:55 +0000
Message-ID: <267356.rc1401287573@nixpkgs.nixlore.dev>
In-Reply-To: <267356.r1743257059@nixpkgs.nixlore.dev>
References: <267356@nixpkgs.nixlore.dev> <267356.r1743257059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267356#discussion_r1401287573
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdrop/package.nix b/pkgs/by-name/hd/hdrop/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Emulate 'tdrop' in Hyprland (run, show and hide specific programs per keybind)";
> +    homepage = "https://github.com/Schweber/hdrop";
> +    changelog = "https://github.com/Schweber/hdrop/releases/tag/${version}";
> +    license = licenses.agpl3;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [Schweber];

```suggestion
    maintainers = with maintainers; [ Schweber ];
```
