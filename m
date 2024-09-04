From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-fingers: 2.1.1 -> 2.2.2
Date: Wed, 04 Sep 2024 06:49:32 +0000
Message-ID: <336863.rc1743165305@nixpkgs.nixlore.dev>
In-Reply-To: <336863.patch.c9c7974117d1@nixpkgs.nixlore.dev>
References: <336863@nixpkgs.nixlore.dev> <336863.patch.c9c7974117d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336863#discussion_r1743165305
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/tmux-fingers/default.nix b/pkgs/misc/tmux-plugins/tmux-fingers/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    doCheck = false;
> +    doInstallCheck = false;
> +
> +    nativeBuildInputs = [
> +      crystal
> +      shards
> +    ];

Never used this builder, but usually these would be part of the default inputs. Is this not the case for `buildCrystalPackage`?

```suggestion
```
