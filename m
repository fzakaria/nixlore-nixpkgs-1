From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] claude-squad: init at 1.0.10
Date: Tue, 15 Jul 2025 14:43:49 +0000
Message-ID: <424155.rc2207715228@nixpkgs.nixlore.dev>
In-Reply-To: <424155.patch.58e5cb37746e@nixpkgs.nixlore.dev>
References: <424155@nixpkgs.nixlore.dev> <424155.patch.58e5cb37746e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424155#discussion_r2207715228
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-squad/package.nix b/pkgs/by-name/cl/claude-squad/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = {
> +    description = "Terminal application for managing multiple AI coding agents in isolated workspaces";
> +    homepage = "https://github.com/smtg-ai/claude-squad";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ benjaminkitt ];
> +    mainProgram = "cs";
> +    platforms = lib.platforms.unix ++ lib.platforms.darwin;

```suggestion
    platforms = lib.platforms.unix;
```

darwin is unix
