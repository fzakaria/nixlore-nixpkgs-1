From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julius: darwin build, add maintainer
Date: Mon, 10 Jun 2024 16:47:34 +0000
Message-ID: <318047.rc1633549133@nixpkgs.nixlore.dev>
In-Reply-To: <318047.patch.fc7e5a2b819f@nixpkgs.nixlore.dev>
References: <318047@nixpkgs.nixlore.dev> <318047.patch.fc7e5a2b819f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318047#discussion_r1633549133
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/julius/default.nix b/pkgs/games/julius/default.nix
> @@ -5,8 +5,11 @@
>  , SDL2_mixer
>  , cmake
>  , libpng
> +, runCommand

```suggestion
```
