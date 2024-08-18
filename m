From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Sun, 18 Aug 2024 15:47:24 +0000
Message-ID: <335625.rc1721006649@nixpkgs.nixlore.dev>
In-Reply-To: <335625.rc1721003309@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev> <335625.rc1721003309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#discussion_r1721006649
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
> @@ -0,0 +1,117 @@
> [...]
> +              # name,
> +              # Name, Comment (for desktop entry)
> +              # Compositor-Package -> The main binary could be extracted from getExe
> +              # which would then be used in `Exec` of desktop entry
> +              compositorPrettyName = lib.mkOption {
> +                type = lib.types.str;
> +                description = "The full name of the desktop entry file.";
> +                example = "ExampleWaylandCompositor";

I included that just above.

https://github.com/NixOS/nixpkgs/blob/1cf2e9be457d75a71f6abfbc30dbf4b17219c5a4/nixos/modules/programs/wayland/uwsm.nix#L81-L92
