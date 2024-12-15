From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Sun, 15 Dec 2024 23:04:03 +0000
Message-ID: <302959.rc1885921711@nixpkgs.nixlore.dev>
In-Reply-To: <302959.patch.7e95ba9df377@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev> <302959.patch.7e95ba9df377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#discussion_r1885921711
X-GitHub-Login: SuperSandro2000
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

We should substitute the version number in here
