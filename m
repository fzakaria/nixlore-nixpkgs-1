From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Tue, 17 Dec 2024 21:08:03 +0000
Message-ID: <302959.rc1889224216@nixpkgs.nixlore.dev>
In-Reply-To: <302959.rc1885921768@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev> <302959.rc1885921768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#discussion_r1889224216
X-GitHub-Login: stv0g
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

I've reworked this in da57d7998d6f3b3b8e009f53050f062ad77bf291
