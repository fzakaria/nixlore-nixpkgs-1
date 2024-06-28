From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] root: 6.32.00 -> 6.32.02
Date: Fri, 28 Jun 2024 13:11:44 +0000
Message-ID: <322283.rc1658723932@nixpkgs.nixlore.dev>
In-Reply-To: <322283.patch.848699d4c1f6@nixpkgs.nixlore.dev>
References: <322283@nixpkgs.nixlore.dev> <322283.patch.848699d4c1f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322283#discussion_r1658723932
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -56,15 +56,15 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://root.cern.ch/download/root_v${version}.source.tar.gz";
> -    hash = "sha256-EvIDaBpZBBxHTOlSN2Hm8OiGGzvueN9feZqNtVGJ5dI=";
> +    hash = "sha256-PQ92vwWFfhgHzPssngFPUlvLYl+UojcLRV9LFklhYC0=";
>    };
>  
>    clad_src = fetchgit {

Add a link to https://github.com/root-project/root/blob/master/interpreter/cling/tools/plugins/clad/CMakeLists.txt#L76 above the ref (You could also automate checking it if theres no hard failure)
