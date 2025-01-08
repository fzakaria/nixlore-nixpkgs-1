From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sirula: 1.0.0-unstable -> 1.1.0
Date: Wed, 08 Jan 2025 02:32:25 +0000
Message-ID: <371977.rc1906258706@nixpkgs.nixlore.dev>
In-Reply-To: <371977.patch.e22fb5eb86f5@nixpkgs.nixlore.dev>
References: <371977@nixpkgs.nixlore.dev> <371977.patch.e22fb5eb86f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371977#discussion_r1906258706
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sirula/package.nix b/pkgs/by-name/si/sirula/package.nix
> @@ -1,36 +1,27 @@
> [...]
>  
> -  buildInputs = [
> -    gtk3
> -    gtk-layer-shell
> -  ];
> +  buildInputs = [ gtk3 gtk-layer-shell ];
>  
>    meta = with lib; {

```suggestion 
meta = {
    description = "Simple app launcher for wayland written in rust";
    homepage = "https://github.com/DorianRudolph/sirula";
    license = [ lib.licenses.gpl3Plus ];
    maintainers = [ ];
    platforms = [ lib.platforms.linux ];
  };
}
```
Use of `with lib;` is discouraged. 
Also, do you mind adpoting this package (possibly later)?
