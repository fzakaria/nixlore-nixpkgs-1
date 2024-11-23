From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-env-json: init at 0.9.1
Date: Sat, 23 Nov 2024 11:41:12 +0000
Message-ID: <358140.rc1855178287@nixpkgs.nixlore.dev>
In-Reply-To: <358140.patch.3dbaadcc5479@nixpkgs.nixlore.dev>
References: <358140@nixpkgs.nixlore.dev> <358140.patch.3dbaadcc5479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358140#discussion_r1855178287
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-env-json/package.nix b/pkgs/by-name/ba/bash-env-json/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Export Bash environment as JSON for import into modern shells like Elvish and Nushell ";
> +    homepage = "https://github.com/tesujimath/bash-env-json";
> +    mainProgram = "bash-env-json";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ jaredmontoya ];

```suggestion
    maintainers = with lib.maintainers; [ jaredmontoya ];
    platforms = lib.platforms.all;
```
