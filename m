From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbconvert: init at 1.0.4
Date: Sun, 03 Nov 2024 20:49:58 +0000
Message-ID: <350741.rc1827063976@nixpkgs.nixlore.dev>
In-Reply-To: <350741.patch.e7e66352e9c5@nixpkgs.nixlore.dev>
References: <350741@nixpkgs.nixlore.dev> <350741.patch.e7e66352e9c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350741#discussion_r1827063976
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbconvert/package.nix b/pkgs/by-name/cb/cbconvert/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    description = "A Comic Book converter";
> +    homepage = "https://github.com/gen2brain/cbconvert";
> +    changelog = "https://github.com/gen2brain/cbconvert/releases/tag/v${version}";
> +    license = with lib.licenses; [ gpl3Only ];
> +    platforms = with lib.platforms; linux ++ darwin ++ windows;
> +    broken = !stdenv.hostPlatform.isLinux;
> +    maintainers = with lib.maintainers; [ jwillikers ];
> +    mainProgram = "${pname}";

```suggestion
    mainProgram = "cbconvert";
```
