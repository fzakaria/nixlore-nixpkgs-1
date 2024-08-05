From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal-dock: init at 2.2
Date: Mon, 05 Aug 2024 07:40:57 +0000
Message-ID: <332121.rc1703676853@nixpkgs.nixlore.dev>
In-Reply-To: <332121.patch.613cb4e8a553@nixpkgs.nixlore.dev>
References: <332121@nixpkgs.nixlore.dev> <332121.patch.613cb4e8a553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332121#discussion_r1703676853
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crystal-dock/package.nix b/pkgs/by-name/cr/crystal-dock/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    description = "Cool dock (desktop panel) for Linux desktop.";
> +    mainProgram = "crystal-dock";
> +    license = licenses.gpl3Only;
> +    homepage = "https://github.com/dangvd/crystal-dock";
> +    maintainers = with maintainers; [ rafameou ];
> +    platforms = platforms.linux;
> +  };
> +}

Close the newly opened parenthesis before `finalAttrs` on the `mkDerivation`-line:
```suggestion
})
```
