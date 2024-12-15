From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Sun, 15 Dec 2024 23:04:23 +0000
Message-ID: <302959.rc1885921768@nixpkgs.nixlore.dev>
In-Reply-To: <302959.patch.7e95ba9df377@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev> <302959.patch.7e95ba9df377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#discussion_r1885921768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/common.nix b/pkgs/by-name/et/ethercat/common.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  src = fetchFromGitLab {
> +    owner = "etherlab.org";
> +    repo = "ethercat";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-Ki8WUKUW4O9SNFTVIXrWpL6suCu7j2nLQtpWVsUoiK0=";
> +    fetchSubmodules = withDocs;
> +    leaveDotGit = withDocs;

This will not work as the hash changes
