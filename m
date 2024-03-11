From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpnote: init at 1.23.9
Date: Mon, 11 Mar 2024 11:54:08 +0000
Message-ID: <294931.rc1519595493@nixpkgs.nixlore.dev>
In-Reply-To: <294931.patch.9b5f5844404f@nixpkgs.nixlore.dev>
References: <294931@nixpkgs.nixlore.dev> <294931.patch.9b5f5844404f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294931#discussion_r1519595493
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpnote/package.nix b/pkgs/by-name/tp/tpnote/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  meta = {
> +    lib.changelog = "https://github.com/getreu/tp-note/releases/tag/v${version}";
> +    lib.description = "Markup enhanced granular note-taking";
> +    lib.homepage = "https://blog.getreu.net/projects/tp-note/";
> +    lib.license = lib.licenses.mit;
> +    lib.maintainers = with lib.maintainers; [ getreu ];
> +    lib.meta.mainProgram = "tpnote";
> +  };

```suggestion
  meta = {
    changelog = "https://github.com/getreu/tp-note/releases/tag/v${version}";
    description = "Markup enhanced granular note-taking";
    homepage = "https://blog.getreu.net/projects/tp-note/";
    license = lib.licenses.mit;
    mainProgram = "tpnote";
    maintainers = with lib.maintainers; [ getreu ];
  };
```
