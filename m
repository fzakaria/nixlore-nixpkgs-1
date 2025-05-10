From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creduce: move to by-name; 2.10.0 - > 2.10.0-unstable-2024-06-01
Date: Sat, 10 May 2025 14:51:32 +0000
Message-ID: <405598.rc2083214041@nixpkgs.nixlore.dev>
In-Reply-To: <405598.rc2081920754@nixpkgs.nixlore.dev>
References: <405598@nixpkgs.nixlore.dev> <405598.rc2081920754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405598#discussion_r2083214041
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creduce/package.nix b/pkgs/by-name/cr/creduce/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      C-Reduce is a tool that takes a large C or C++ program that has a
> +      property of interest (such as triggering a compiler bug) and
> +      automatically produces a much smaller C/C++ program that has the same
> +      property.  It is intended for use by people who discover and report
> +      bugs in compilers and other tools that process C/C++ code.
> +    '';
> +    mainProgram = "creduce";
> +    maintainers = [ ];

no thanks
