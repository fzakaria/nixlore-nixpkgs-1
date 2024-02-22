From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cobang: 0.10.1 -> 0.10.5
Date: Thu, 22 Feb 2024 19:54:22 +0000
Message-ID: <285550.rc1499862551@nixpkgs.nixlore.dev>
In-Reply-To: <285550.patch.5f7ee2108b26@nixpkgs.nixlore.dev>
References: <285550@nixpkgs.nixlore.dev> <285550.patch.5f7ee2108b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285550#discussion_r1499862551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cobang/default.nix b/pkgs/applications/misc/cobang/default.nix
> @@ -1,72 +1,72 @@
> [...]
>    ];
>  
>    buildInputs = [
> -    atk
> -    gdk-pixbuf
> +    # Requires v4l2src
>      gst-plugins-good
> +    # Namespaces

```suggestion
    # For Gobject Namespaces
```
