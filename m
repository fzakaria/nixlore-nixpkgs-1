From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j-mc-2-obj: init at 126
Date: Mon, 02 Dec 2024 17:34:49 +0000
Message-ID: <323556.rc1866305054@nixpkgs.nixlore.dev>
In-Reply-To: <323556.rc1865008315@nixpkgs.nixlore.dev>
References: <323556@nixpkgs.nixlore.dev> <323556.rc1865008315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323556#discussion_r1866305054
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jm/jmc2obj/package.nix b/pkgs/by-name/jm/jmc2obj/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      --add-flags "-jar $out/share/jMc2Obj/jMc2Obj-${version}.jar"
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Java-based Minecraft-to-OBJ exporter";
> +    homepage = "https://github.com/jmc2obj/j-mc-2-obj";
> +    license = lib.licenses.unfree; # this project has still no license

theres a license here I fixed the license in nixpkgs
https://github.com/jmc2obj/j-mc-2-obj/blob/master/conf/license.txt
