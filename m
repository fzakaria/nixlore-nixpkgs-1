From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{kokoro, misaki}: init at 0-unstable-2025-06-16
Date: Fri, 20 Jun 2025 19:16:38 +0000
Message-ID: <417378.rc2159546284@nixpkgs.nixlore.dev>
In-Reply-To: <417378.patch.b08e5d1b4b45@nixpkgs.nixlore.dev>
References: <417378@nixpkgs.nixlore.dev> <417378.patch.b08e5d1b4b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417378#discussion_r2159546284
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/misaki/default.nix b/pkgs/development/python-modules/misaki/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    rev = "49ddead831fc1a46beab3f9cb6064d93fd3f6347";
> +    hash = "sha256-XkmCG0Vkw/iyLNmwhaW5gp6sg8ieHFeK6fBJ3Jb+J8Q=";
> +  };
> +
> +  patches = [
> +    (fetchpatch2 {
> +      name = "pr82-remove-pip-dependency.patch";
> +      url = "https://github.com/hexgrad/misaki/commit/7d2fdff9fe046dd52b638bbb1b243fb789f4cb31.patch";

Append ?full_index=1.  The hash will also need to change.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches

> GitHub supports appending ?full_index=1 to the URL
