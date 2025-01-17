From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_kitty:_0.38.1_=E2=86=92_0.39.0?=
Date: Fri, 17 Jan 2025 01:39:10 +0000
Message-ID: <374347.rc1919441716@nixpkgs.nixlore.dev>
In-Reply-To: <374347.patch.7f28294ee5a0@nixpkgs.nixlore.dev>
References: <374347@nixpkgs.nixlore.dev> <374347.patch.7f28294ee5a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374347#discussion_r1919441716
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -245,19 +309,24 @@ buildPythonApplication rec {
> [...]
> -    updateScript = nix-update-script {};
> +    updateScript = nix-update-script { };
>    };
>  
>    meta = with lib; {
>      homepage = "https://github.com/kovidgoyal/kitty";
> -    description = "Modern, hackable, featureful, OpenGL based terminal emulator";
> +    description = "The fast, feature-rich, GPU based terminal emulator";

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

Also prefer present tense for commit messages (i.e., `changed` -> `update`)
