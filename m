From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] intel-compute-runtime: 24.52.32224.5 -> 25.09.32961.5
Date: Fri, 21 Mar 2025 01:57:44 +0000
Message-ID: <390376.rc2006722191@nixpkgs.nixlore.dev>
In-Reply-To: <390376.rc1998827376@nixpkgs.nixlore.dev>
References: <390376@nixpkgs.nixlore.dev> <390376.rc1998827376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390376#discussion_r2006722191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
> @@ -69,16 +71,21 @@ stdenv.mkDerivation rec {
>        $out/lib/intel-opencl/libigdrcl.so
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

When I ran it locally, it suggested a downgrade to me. Please just omit the updater for now. We also need to check the dependencies for each version, so auto updates are kinda dangerous.
