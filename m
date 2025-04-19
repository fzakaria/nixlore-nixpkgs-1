From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glitchtip: 4.2.5 -> 4.2.10, refactor
Date: Sat, 19 Apr 2025 19:59:21 +0000
Message-ID: <398613.rc2051569293@nixpkgs.nixlore.dev>
In-Reply-To: <398613.rc2051558575@nixpkgs.nixlore.dev>
References: <398613@nixpkgs.nixlore.dev> <398613.rc2051558575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398613#discussion_r2051569293
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16788,6 +16788,8 @@ self: super: with self; {
>  
>    symbolic = callPackage ../development/python-modules/symbolic { };
>  
> +  symbolic_10 = callPackage ../development/python-modules/symbolic/10.nix { };

Thanks, I didn't know that. I just assumed it was ok since there are some other versioned attributes as well (e.g. `django_{3,4,5}`, `tree-sitter_0_21` and `beancount_2`). Anyway, I just opened #400159
