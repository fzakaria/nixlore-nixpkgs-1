From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Tue, 17 Dec 2024 21:08:53 +0000
Message-ID: <302959.rc1889225378@nixpkgs.nixlore.dev>
In-Reply-To: <302959.rc1885921655@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev> <302959.rc1885921655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#discussion_r1889225378
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/common.nix b/pkgs/by-name/et/ethercat/common.nix
> @@ -0,0 +1,61 @@
> [...]
> +    repo = "ethercat";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-Ki8WUKUW4O9SNFTVIXrWpL6suCu7j2nLQtpWVsUoiK0=";
> +    fetchSubmodules = withDocs;
> +    leaveDotGit = withDocs;
> +  };
> +
> +  meta = {

Fixed in e792a4370cc0140573d19c4013ce7b375f464d10
