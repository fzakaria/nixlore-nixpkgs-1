From: "aurreland" <aurreland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Thu, 01 Aug 2024 15:44:58 +0000
Message-ID: <331491.rc1700418520@nixpkgs.nixlore.dev>
In-Reply-To: <331491.rc1700404045@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.rc1700404045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1700418520
X-GitHub-Login: aurreland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://www.materialmaker.org/";
> +    description = "Tool based on Godot Engine that can be used to create textures procedurally and paint 3D models";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.x86_64-linux;
> +    maintainers = with libmaintainers; [ aurreland ];
> +    mainProgram = "material-maker";
> +  };

My bad, didnt pay attention
