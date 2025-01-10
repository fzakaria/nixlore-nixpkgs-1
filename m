From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.runstats: init at 2.0.0
Date: Fri, 10 Jan 2025 16:56:44 +0000
Message-ID: <371277.rc1910660464@nixpkgs.nixlore.dev>
In-Reply-To: <371277.rc1910602911@nixpkgs.nixlore.dev>
References: <371277@nixpkgs.nixlore.dev> <371277.rc1910602911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371277#discussion_r1910660464
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/runstats/default.nix b/pkgs/development/python-modules/runstats/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "python-runstats";
> +    tag = "v${version}";
> +    hash = "sha256-YF6S5w/ccWM08nl9inWGbaLKJ8/ivW6c7A9Ny20fldU=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    cython

Alright, thanks for the clarification.
