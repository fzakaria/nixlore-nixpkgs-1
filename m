From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mattermost-desktop: 5.9.0 -> 5.10.2; build from source
Date: Sat, 11 Jan 2025 20:24:10 +0000
Message-ID: <370210.rc1912214930@nixpkgs.nixlore.dev>
In-Reply-To: <370210.patch.a95cc2b35bbd@nixpkgs.nixlore.dev>
References: <370210@nixpkgs.nixlore.dev> <370210.patch.a95cc2b35bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370210#discussion_r1912214930
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
> @@ -1,76 +1,93 @@
> [...]
> +    };
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
>      description = "Mattermost Desktop client";
>      mainProgram = "mattermost-desktop";
>      homepage = "https://about.mattermost.com/";

```suggestion
    homepage = "https://about.mattermost.com/";
    changelog = "https://github.com/mattermost/desktop/releases/tag/${src.tag}";
```
