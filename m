From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elia: init at 1.10.0
Date: Sat, 07 Dec 2024 23:19:12 +0000
Message-ID: <357585.rc1874578950@nixpkgs.nixlore.dev>
In-Reply-To: <357585.patch.090219b410de@nixpkgs.nixlore.dev>
References: <357585@nixpkgs.nixlore.dev> <357585.patch.090219b410de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357585#discussion_r1874578950
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elia/package.nix b/pkgs/by-name/el/elia/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pname = "elia";
> +  version = "1.10.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "darrenburns";
> +    repo = "elia";
> +    rev = "refs/tags/${version}";

See above
