From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] git-dump: init at 1.0.8
Date: Tue, 11 Mar 2025 23:14:58 +0000
Message-ID: <388988.rc1990261719@nixpkgs.nixlore.dev>
In-Reply-To: <388988.patch.ec744fd47274@nixpkgs.nixlore.dev>
References: <388988@nixpkgs.nixlore.dev> <388988.patch.ec744fd47274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388988#discussion_r1990261719
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-dumper/package.nix b/pkgs/by-name/gi/git-dumper/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "arthaud";
> +    repo = "git-dumper";
> +    rev = version;
> +    hash = "sha256-XU+6Od+mC8AV+w7sd8JaMB2Lc81ekeDLDiGGNu6bU0A=";
> +  };
> +
> +  build-system = [
> +    python3.pkgs.setuptools

same here, use `python3Packages.setuptools`
