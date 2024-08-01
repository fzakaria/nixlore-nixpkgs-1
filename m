From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Thu, 01 Aug 2024 14:14:05 +0000
Message-ID: <331491.rc1700280738@nixpkgs.nixlore.dev>
In-Reply-To: <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.patch.2ff37bd463d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1700280738
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://www.materialmaker.org/";
> +    description = "Tool based on Godot Engine that can be used to create textures procedurally and paint 3D models.";
> +    license = licenses.mit;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ aurreland ];

```suggestion
  meta = {
    homepage = "https://www.materialmaker.org/";
    description = "Tool based on Godot Engine that can be used to create textures procedurally and paint 3D models.";
    license = lib.licenses.mit;
    platforms = lib.platforms.x86_64-linux;
    maintainers = with lib.maintainers; [ aurreland ];
```

See https://github.com/NixOS/nixpkgs/issues/208242
