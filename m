From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autobase: init at 7.7.0
Date: Sat, 03 May 2025 19:37:48 +0000
Message-ID: <403638.rc2072453665@nixpkgs.nixlore.dev>
In-Reply-To: <403638.patch.d5ecbe5676c2@nixpkgs.nixlore.dev>
References: <403638@nixpkgs.nixlore.dev> <403638.patch.d5ecbe5676c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403638#discussion_r2072453665
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobase/package.nix b/pkgs/by-name/au/autobase/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-oorYb9i/prb/5Jt/hNQcq/NPQq/kAhI2KU8d28nPv/0=";
> +
> +  dontNpmBuild = true;
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} ./package-lock.json

the repo already has a package.json. Please remove from this PR unless there is a compelling reason to include it then add a comment stating why.
