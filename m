From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprswitch: init at 3.3.2
Date: Mon, 10 Mar 2025 14:07:29 +0000
Message-ID: <388687.rc1987360780@nixpkgs.nixlore.dev>
In-Reply-To: <388687.patch.8d41e45d35d4@nixpkgs.nixlore.dev>
References: <388687@nixpkgs.nixlore.dev> <388687.patch.8d41e45d35d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388687#discussion_r1987360780
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprswitch/package.nix b/pkgs/by-name/hy/hyprswitch/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    gtk4-layer-shell
> +  ];
> +
> +  meta = {
> +    description = "A CLI/GUI that allows switching between windows in Hyprland";

```suggestion
    description = "CLI/GUI that allows switching between windows in Hyprland";
```
