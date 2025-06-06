From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 06 Jun 2025 19:38:36 +0000
Message-ID: <414553.rc2132813723@nixpkgs.nixlore.dev>
In-Reply-To: <414553.patch.b139e8d93333@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev> <414553.patch.b139e8d93333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#discussion_r2132813723
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtrace/package.nix b/pkgs/by-name/li/libtrace/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "LibtraceTeam";
> +    repo = "libtrace";
> +    tag = finalAttrs.version;
> +    hash = "sha256-impZrZOOORsQaUz04pkCXGxJkXGaCBcJD390hm74peA=";
> +  };
> +

above
