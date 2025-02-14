From: "bioball" <bioball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.26.2
Date: Fri, 14 Feb 2025 00:38:55 +0000
Message-ID: <286658.rc1955393738@nixpkgs.nixlore.dev>
In-Reply-To: <286658.patch.077024241bf9@nixpkgs.nixlore.dev>
References: <286658@nixpkgs.nixlore.dev> <286658.patch.077024241bf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286658#discussion_r1955393738
X-GitHub-Login: bioball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +
> +  __darwinAllowLocalNetworking = true;
> +
> +  gradleFlags = [
> +    "-x" "spotlessCheck"
> +    "-DreleaseBuild=true"
> +    "-Dorg.gradle.java.home=${jdk17}"

Heads up: Pkl 0.28 will require Java 21 to build.

Java 21 can be used to build Pkl 0.26.2 as well, so, you might want to just switch to it now.
