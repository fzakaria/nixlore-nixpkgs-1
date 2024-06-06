From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Thu, 06 Jun 2024 17:50:49 +0000
Message-ID: <277811.rc1629983223@nixpkgs.nixlore.dev>
In-Reply-To: <277811.patch.47418c6b9b2e@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.patch.47418c6b9b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1629983223
X-GitHub-Login: rhendric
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

Does this need a compiler or can it use `stdenvNoCC`?
