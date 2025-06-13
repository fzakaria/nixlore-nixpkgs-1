From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea-mcp-server: init at 0.2.0 and add conneroisu as maintainer
Date: Fri, 13 Jun 2025 20:43:17 +0000
Message-ID: <414358.rc2146066878@nixpkgs.nixlore.dev>
In-Reply-To: <414358.patch.a36484e29790@nixpkgs.nixlore.dev>
References: <414358@nixpkgs.nixlore.dev> <414358.patch.a36484e29790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414358#discussion_r2146066878
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea-mcp-server/package.nix b/pkgs/by-name/gi/gitea-mcp-server/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    '';
> +    homepage = "https://gitea.com/gitea/gitea-mcp";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;
> +    mainProgram = "gitea-mcp";
> +    maintainers = with lib.maintainers; [ connerohnesorge ];
> +  };
> +}

```suggestion
})
```
