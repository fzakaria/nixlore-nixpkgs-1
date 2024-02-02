From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugdom2: init at 4.0.0
Date: Fri, 02 Feb 2024 21:27:49 +0000
Message-ID: <279599.rc1476749053@nixpkgs.nixlore.dev>
In-Reply-To: <279599.patch.07dfda42f678@nixpkgs.nixlore.dev>
References: <279599@nixpkgs.nixlore.dev> <279599.patch.07dfda42f678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279599#discussion_r1476749053
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bugdom2/package.nix b/pkgs/by-name/bu/bugdom2/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    wrapProgram $out/bin/Bugdom2 --chdir "$out/share/Bugdom2"
> +    install -Dm644 $src/packaging/io.jor.bugdom2.desktop $out/share/applications/io.jor.bugdom2.desktop
> +    install -Dm644 $src/packaging/io.jor.bugdom2.png $out/share/pixmaps/io.jor.bugdom2.png
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "This is a port of Pangea Softwares 2002 game Bugdom 2 to modern operating systems";

```suggestion
    description = "A port of Pangea Softwares 2002 game Bugdom 2 to modern operating systems";
```
