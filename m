From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simple-completion-language-server: init at 0-unstable-2025-01-31
Date: Fri, 31 Jan 2025 20:42:32 +0000
Message-ID: <378338.rc1937961104@nixpkgs.nixlore.dev>
In-Reply-To: <378338.r2587836136@nixpkgs.nixlore.dev>
References: <378338@nixpkgs.nixlore.dev> <378338.r2587836136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378338#discussion_r1937961104
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -747,6 +747,8 @@ with pkgs;
>      lua = luajit;
>    };
>  
> +  simple-completion-language-server = callPackage ../by-name/si/simple-completion-language-server/package.nix { };

I think this is not needed for packages in `pkgs/by-name/*/*/package.nix`
