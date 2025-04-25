From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensta: init at 0-unstable-2025-04-24
Date: Fri, 25 Apr 2025 15:55:40 +0000
Message-ID: <401446.rc2060500163@nixpkgs.nixlore.dev>
In-Reply-To: <401446.rc2059962353@nixpkgs.nixlore.dev>
References: <401446@nixpkgs.nixlore.dev> <401446.rc2059962353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401446#discussion_r2060500163
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensta/package.nix b/pkgs/by-name/op/opensta/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    sha256 = "1v8xicv5syp3x6gn5f2rdn9rdg9pj6x60qdkdik8izzc25s2cjac";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    bison
> +    flex
> +    git

The Git revision might be nice to have to ease (upstream) bug reporting, as we are building unstable versions.
