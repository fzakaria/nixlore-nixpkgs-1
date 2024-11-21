From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rogcat: init at 0.4.7
Date: Thu, 21 Nov 2024 22:02:28 +0000
Message-ID: <357615.rc1852968012@nixpkgs.nixlore.dev>
In-Reply-To: <357615.patch.5904f8766b88@nixpkgs.nixlore.dev>
References: <357615@nixpkgs.nixlore.dev> <357615.patch.5904f8766b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357615#discussion_r1852968012
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rogcat/package.nix b/pkgs/by-name/ro/rogcat/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    description = "Adb logcat wrapper";
> +    homepage = "https://github.com/flxo/rogcat";
> +    changelog = "https://github.com/flxo/rogcat/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ genga898 ];
> +    mainProgram = "rogcat";
> +  };
> +

```suggestion
```
