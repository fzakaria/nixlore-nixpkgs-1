From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Fri, 07 Jun 2024 19:30:10 +0000
Message-ID: <277811.rc1631612563@nixpkgs.nixlore.dev>
In-Reply-To: <277811.rc1629983223@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.rc1629983223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1631612563
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yourkit-java/package.nix b/pkgs/by-name/yo/yourkit-java/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    exec = "yourkit-java-profiler %f";
> +    icon = "yourkit-java-profiler";
> +    categories = [ "Development" "Java" "Profiling" ];
> +    terminal = false;
> +    startupWMClass = "YourKit Java Profiler";
> +  };
> +in
> +stdenv.mkDerivation {

`stdenvNoCC` works.  All other suggestions have been incorporated too.
