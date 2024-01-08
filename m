From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugdom2: init at 4.0.0
Date: Mon, 08 Jan 2024 13:12:59 +0000
Message-ID: <279599.rc1444615514@nixpkgs.nixlore.dev>
In-Reply-To: <279599.r1809065125@nixpkgs.nixlore.dev>
References: <279599@nixpkgs.nixlore.dev> <279599.r1809065125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279599#discussion_r1444615514
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/bugdom2/default.nix b/pkgs/games/bugdom2/default.nix
> @@ -0,0 +1,42 @@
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
    description = "A port of the game Bugdom 2 from Pangea Softwares 2002 to modern operating systems";
```
