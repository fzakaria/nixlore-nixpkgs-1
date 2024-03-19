From: "squarepear" <squarepear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdtoolkit_4: init at 4.2.2
Date: Tue, 19 Mar 2024 19:09:24 +0000
Message-ID: <291040.rc1530946545@nixpkgs.nixlore.dev>
In-Reply-To: <291040.rc1530045957@nixpkgs.nixlore.dev>
References: <291040@nixpkgs.nixlore.dev> <291040.rc1530045957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291040#discussion_r1530946545
X-GitHub-Login: squarepear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -414,6 +414,8 @@ mapAliases ({
>    godot-headless = throw "godot-headless has been renamed to godot3-headless to distinguish from version 4"; # Added 2023-07-16
>    godot-server = throw "godot-server has been renamed to godot3-server to distinguish from version 4"; # Added 2023-07-16
>  
> +  gdtoolkit = throw "gdtoolkit has been renamed to gdtoolkit_3 to distinguish from version 4"; # Added 2024-02-17

Like with the package name, I followed how this was implemented for Godot 3 and 4.

https://github.com/NixOS/nixpkgs/blob/614b4613980a522ba49f0d194531beddbb7220d3/pkgs/top-level/aliases.nix#L327
