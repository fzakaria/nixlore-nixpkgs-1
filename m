From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add support for more assemblers in pwntools
Date: Sat, 07 Sep 2024 02:39:01 +0000
Message-ID: <339556.rc1747874537@nixpkgs.nixlore.dev>
In-Reply-To: <339556.rc1746869312@nixpkgs.nixlore.dev>
References: <339556@nixpkgs.nixlore.dev> <339556.rc1746869312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339556#discussion_r1747874537
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10690,6 +10690,11 @@ self: super: with self; {
>      debugger = pkgs.gdb;
>    };
>  
> +  pwntools-full = callPackage ../development/python-modules/pwntools {

Sounds like we should just enable everything by default then and let the user trim their pwntools installation if absolutely necessary? As someone who's used pwntools occasionally for CTF stuff, that seems much more convenient for my usage.
