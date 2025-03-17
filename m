From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] intel-compute-runtime: 24.52.32224.5 -> 25.09.32961.5
Date: Mon, 17 Mar 2025 19:07:48 +0000
Message-ID: <390376.rc1999448231@nixpkgs.nixlore.dev>
In-Reply-To: <390376.rc1998827376@nixpkgs.nixlore.dev>
References: <390376@nixpkgs.nixlore.dev> <390376.rc1998827376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390376#discussion_r1999448231
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
> @@ -69,16 +71,21 @@ stdenv.mkDerivation rec {
>        $out/lib/intel-opencl/libigdrcl.so
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

Is there a way to tell `nix-update` to use releases instead of tags? The project readme suggests that the default behaviour fetches the latest release, it never mentions tags. @Mic92?
