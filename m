From: "ElleNajt" <ElleNajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Dataframe_image init
Date: Sun, 09 Mar 2025 20:51:21 +0000
Message-ID: <388352.rc1986417296@nixpkgs.nixlore.dev>
In-Reply-To: <388352.rc1986403209@nixpkgs.nixlore.dev>
References: <388352@nixpkgs.nixlore.dev> <388352.rc1986403209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388352#discussion_r1986417296
X-GitHub-Login: ElleNajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataframe_image/default.nix b/pkgs/development/python-modules/dataframe_image/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +  pname = "dataframe_image";
> +  inherit version;
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "dexplo";
> +    repo = "dataframe_image";
> +    rev = "v${version}";

Thanks, fixed!
