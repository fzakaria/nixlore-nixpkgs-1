From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonring: init at 0.0.950
Date: Sun, 06 Jul 2025 06:40:37 +0000
Message-ID: <422840.rc2188052095@nixpkgs.nixlore.dev>
In-Reply-To: <422840.patch.b30e1041cd20@nixpkgs.nixlore.dev>
References: <422840@nixpkgs.nixlore.dev> <422840.patch.b30e1041cd20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422840#discussion_r2188052095
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonring/package.nix b/pkgs/by-name/mo/moonring/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    '';
> +    license = lib.licenses.unfree;
> +    homepage = "https://store.steampowered.com/app/2373630/Moonring/";
> +    maintainers = [ lib.maintainers.jonhermansen ];
> +    platforms = love.meta.platforms;
> +    mainProgram = "moonring";
> +  };
> +}

```suggestion
})
```
