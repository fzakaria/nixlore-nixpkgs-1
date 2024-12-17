From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Tue, 17 Dec 2024 21:08:18 +0000
Message-ID: <302959.rc1889224762@nixpkgs.nixlore.dev>
In-Reply-To: <302959.rc1885921711@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev> <302959.rc1885921711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#discussion_r1889224762
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/common.nix b/pkgs/by-name/et/ethercat/common.nix
> @@ -0,0 +1,61 @@
> [...]
> +    fetchSubmodules = withDocs;
> +    leaveDotGit = withDocs;
> +  };
> +
> +  meta = {
> +    description = "IgH EtherCAT Master for Linux";
> +    homepage = "https://etherlab.org/ethercat";
> +    changelog = "https://gitlab.com/etherlab.org/ethercat/-/blob/1.6-devel/NEWS";

Fixed in b2a4c30a695f671775395b2786e66b754e2ceb68
