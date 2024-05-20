From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furmark: init at 2.3.0.0
Date: Mon, 20 May 2024 10:06:46 +0000
Message-ID: <290458.rc1606546483@nixpkgs.nixlore.dev>
In-Reply-To: <290458.patch.ef364e690682@nixpkgs.nixlore.dev>
References: <290458@nixpkgs.nixlore.dev> <290458.patch.ef364e690682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290458#discussion_r1606546483
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +}:
> +
> +let
> +  description = "OpenGL and Vulkan Benchmark and Stress Test";
> +  versions = {
> +    "x86_64-linux" = "2.2.0.0";
> +    "i686-linux" = "2.0.16";
> +  };

non-blocking, but 2.3.0.0 is out. Also, I'm not even sure we should support i686-linux, given that it's [not listed on the download page](https://www.geeks3d.com/furmark/downloads/)
