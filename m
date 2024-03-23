From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbtemulator: init at 1.22.0
Date: Sat, 23 Mar 2024 12:06:11 +0000
Message-ID: <298044.rc1536622639@nixpkgs.nixlore.dev>
In-Reply-To: <298044.rc1536259079@nixpkgs.nixlore.dev>
References: <298044@nixpkgs.nixlore.dev> <298044.rc1536259079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298044#discussion_r1536622639
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbtemulator/package.nix b/pkgs/by-name/cb/cbtemulator/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  version = "1.22.0";
> +
> +  src = (fetchFromGitHub {
> +    owner = "googleapis";
> +    repo = "google-cloud-go";
> +    rev = "bigtable/v${version}";
> +    hash = "sha256-eOi4QFthnmZb5ry/5L7wzr4Fy1pF/H07BzxOnXtmSu4=";
> +  }) + "/bigtable";

I added a comment.
