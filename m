From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recaf: init at 2.21.14, recaf_4: init at 4.0-unstable-2024-11-03
Date: Fri, 22 Nov 2024 14:16:42 +0000
Message-ID: <354184.rc1853982585@nixpkgs.nixlore.dev>
In-Reply-To: <354184.patch.447f4e756bef@nixpkgs.nixlore.dev>
References: <354184@nixpkgs.nixlore.dev> <354184.patch.447f4e756bef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354184#discussion_r1853982585
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recaf_4/package.nix b/pkgs/by-name/re/recaf_4/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Col-E";
> +    repo = "Recaf";
> +    rev = "40ecd657bc52670789f59d7c5fe266fa5940c6ef";
> +    hash = "sha256-NzrvfOCmLqmc1EPBDH8K8FuXYT8XCQddQpd7vTtmemY=";
> +    # Needed for automatic version detection - build script will fail without it
> +    leaveDotGit = true;

Would be better to patch the build script
