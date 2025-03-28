From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] min-ed-launcher: init at 0.11.3
Date: Fri, 28 Mar 2025 11:53:12 +0000
Message-ID: <386645.rc2018525425@nixpkgs.nixlore.dev>
In-Reply-To: <386645.rc2017670931@nixpkgs.nixlore.dev>
References: <386645@nixpkgs.nixlore.dev> <386645.rc2017670931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386645#discussion_r2018525425
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/min-ed-launcher/package.nix b/pkgs/by-name/mi/min-ed-launcher/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +    leaveDotGit = true;
> +  };
> +
> +  projectFile = "MinEdLauncher.sln";
> +  nugetDeps = ./deps.json;
> +  buildInputs = [
> +    git

@ethancedwards8 
> You can probably just substitute in place a value like 000... to that source file and avoid all that.

Why though?

The hash probably has a reason there - eg. for the devs to know what commit someone is on when fixing issues. I'd rather leave it in unless a good reason exists for it to be deleted.
