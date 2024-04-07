From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlr-layout-ui: init at 1.4.7
Date: Sun, 07 Apr 2024 07:38:43 +0000
Message-ID: <301557.rc1554837206@nixpkgs.nixlore.dev>
In-Reply-To: <301557.patch.00090a642949@nixpkgs.nixlore.dev>
References: <301557@nixpkgs.nixlore.dev> <301557.patch.00090a642949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301557#discussion_r1554837206
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlr-layout-ui/package.nix b/pkgs/by-name/wl/wlr-layout-ui/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  propagatedBuildInputs = with python3.pkgs; [
> +    pyglet
> +    tomli
> +    tomli-w
> +  ];
> +
> +  meta = with lib; {
> +    description = "A simple GUI to setup the screens layout on wlroots based systems.";

```suggestion
    description = "A simple GUI to setup the screens layout on wlroots based systems";
```
