From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j-mc-2-obj: init at 126
Date: Thu, 24 Oct 2024 20:47:18 +0000
Message-ID: <323556.rc1815676792@nixpkgs.nixlore.dev>
In-Reply-To: <323556.patch.e5d0a078a547@nixpkgs.nixlore.dev>
References: <323556@nixpkgs.nixlore.dev> <323556.patch.e5d0a078a547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323556#discussion_r1815676792
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jm/jmc2obj/package.nix b/pkgs/by-name/jm/jmc2obj/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +      --add-flags "-jar $out/share/jMc2Obj/jMc2Obj-${version}.jar"
> +  '';
> +
> +  meta = {
> +    description = "Java-based Minecraft-to-OBJ exporter";
> +    homepage = "https://github.com/jmc2obj/j-mc-2-obj";
> +    license = lib.licenses.unfree; # this project has still no license
> +    maintainers = with lib.maintainers; [ eymeric ];

```suggestion
    maintainers = with lib.maintainers; [ eymeric ];
    mainProgram = "jMc2Obj";
```
