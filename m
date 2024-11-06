From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttkbootstrap: init at 1.10.1
Date: Wed, 06 Nov 2024 02:06:57 +0000
Message-ID: <353883.rc1830299812@nixpkgs.nixlore.dev>
In-Reply-To: <353883.patch.95c274e8f2de@nixpkgs.nixlore.dev>
References: <353883@nixpkgs.nixlore.dev> <353883.patch.95c274e8f2de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353883#discussion_r1830299812
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ttkbootstrap/default.nix b/pkgs/development/python-modules/ttkbootstrap/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pillow
> +    tkinter
> +  ];
> +
> +  pythonImportsCheck = [ "ttkbootstrap" ];
> +
> +  meta = {
> +    description = "A supercharged theme extension for tkinter that enables on-demand modern flat style themes inspired by Bootstrap";

```suggestion
    description = "Supercharged theme extension for tkinter that enables on-demand modern flat style themes inspired by Bootstrap";
```
