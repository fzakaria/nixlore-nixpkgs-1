From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gb-studio: init at 3.1.0
Date: Sat, 29 Jun 2024 15:14:02 +0000
Message-ID: <268959.rc1659861265@nixpkgs.nixlore.dev>
In-Reply-To: <268959.patch.b5aefaee8bb6@nixpkgs.nixlore.dev>
References: <268959@nixpkgs.nixlore.dev> <268959.patch.b5aefaee8bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268959#discussion_r1659861265
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gb-studio/default.nix b/pkgs/development/tools/gb-studio/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    homepage = "https://www.gbstudio.dev/";
> +    changelog =
> +      "https://github.com/chrismaltby/${pname}/releases/tag/v${version}";
> +    mainProgram = pname;
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    maintainers = with maintainers; [ musjj ];

```suggestion
    license = lib.licenses.mit;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
    maintainers = with lib.maintainers; [ musjj ];
```
