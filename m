From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks-packages-updater: silence some warnings
Date: Sun, 17 Dec 2023 19:06:58 +0000
Message-ID: <275041.rc1429244829@nixpkgs.nixlore.dev>
In-Reply-To: <275041.patch.c42521b9e676@nixpkgs.nixlore.dev>
References: <275041@nixpkgs.nixlore.dev> <275041.patch.c42521b9e676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275041#discussion_r1429244829
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/updater/updater.py b/pkgs/development/lua-modules/updater/updater.py
> @@ -168,10 +168,12 @@ def generate_pkg_nix(plug: LuaPlugin):
>  
>      cmd = ["luarocks", "nix"]
>  
> +    # test = subprocess.check_output("luarocks", text=True)
> +    # print(test)

question: left over debug print?
