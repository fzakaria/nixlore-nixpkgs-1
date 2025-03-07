From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep-search: init at 1.1.0
Date: Fri, 07 Mar 2025 23:48:27 +0000
Message-ID: <385804.rc1985853687@nixpkgs.nixlore.dev>
In-Reply-To: <385804.r2668638811@nixpkgs.nixlore.dev>
References: <385804@nixpkgs.nixlore.dev> <385804.r2668638811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385804#discussion_r1985853687
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4914,6 +4914,8 @@ with pkgs;
>    semgrep = python3.pkgs.toPythonApplication python3.pkgs.semgrep;
>    inherit (semgrep.passthru) semgrep-core;
>  
> +  semgrep-search = python3.pkgs.toPythonApplication python3.pkgs.semgrep-search;
> +

you might be able to just add something like this in pkgs/by-name/se/semgrep-search. Not sure. Someone will have to check me.
