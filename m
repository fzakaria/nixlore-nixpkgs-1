From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brother-dcpl2550dw: init at 4.0.0-1
Date: Fri, 26 Jul 2024 16:49:08 +0000
Message-ID: <321125.rc1693344235@nixpkgs.nixlore.dev>
In-Reply-To: <321125.rc1685800197@nixpkgs.nixlore.dev>
References: <321125@nixpkgs.nixlore.dev> <321125.rc1685800197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321125#discussion_r1693344235
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brother-dcpl2550dw/package.nix b/pkgs/by-name/br/brother-dcpl2550dw/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +, gnugrep
> +, which
> +}:
> +
> +let
> +  arches = [ "x86_64" "i686" "armv7l" ];
> +
> +  runtimeDeps = [

I'm confident that means to just use the values of these variables in those places where use current use the variables.  This means the `let .. in` block  is no longer necessary.
