From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminal-toys: init at 0.5.0
Date: Fri, 04 Jul 2025 07:05:20 +0000
Message-ID: <391139.rc2184581309@nixpkgs.nixlore.dev>
In-Reply-To: <391139.patch.0e13c2d6f8ba@nixpkgs.nixlore.dev>
References: <391139@nixpkgs.nixlore.dev> <391139.patch.0e13c2d6f8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391139#discussion_r2184581309
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminal-toys/package.nix b/pkgs/by-name/te/terminal-toys/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    homepage = "https://github.com/Seebass22/terminal-toys";
> +    changelog = "https://github.com/Seebass22/terminal-toys/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ yiyu ];
> +    mainProgram = "terminal-toys";
> +  };
> +}

```suggestion
})
```
