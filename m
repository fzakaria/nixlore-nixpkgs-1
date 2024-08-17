From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melos: init at 6.2.0
Date: Sat, 17 Aug 2024 09:54:49 +0000
Message-ID: <334461.rc1720750497@nixpkgs.nixlore.dev>
In-Reply-To: <334461.rc1720739219@nixpkgs.nixlore.dev>
References: <334461@nixpkgs.nixlore.dev> <334461.rc1720739219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334461#discussion_r1720750497
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melos/package.nix b/pkgs/by-name/me/melos/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +in
> +buildDartApplication {
> +  inherit pname version src;
> +
> +  sourceRoot = "${src.name}/packages/melos";
> +
> +  patches = [ ./add-generic-main.patch ];

This patch is not related to a general melos issue.
I added comments over, but it is created by nix with break melos method to find paths to the root of repos.
I can add it to a github gist but I don't think it would be better because nixpkgs will depend on my github gist.
