From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raffi: init at 0.4.0
Date: Sat, 06 Jul 2024 23:41:41 +0000
Message-ID: <324393.rc1667494615@nixpkgs.nixlore.dev>
In-Reply-To: <324393.patch.56cfe4c4a498@nixpkgs.nixlore.dev>
References: <324393@nixpkgs.nixlore.dev> <324393.patch.56cfe4c4a498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324393#discussion_r1667494615
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postFixup = ''
> +    wrapProgram $out/bin/raffi \
> +      --prefix PATH : ${lib.makeBinPath ([ fuzzel ] ++ additionalPrograms)}
> +  '';
> +
> +  meta = {
> +    description = "Fuzzel launcher based on yaml configuration";
> +    homepage = "https://github.com/chmouel/raffi";

```suggestion
    homepage = "https://github.com/chmouel/raffi";
    changelog = "https://github.com/chmouel/raffi/releases/tag/v${version}";
```
