From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: unbreak on darwin
Date: Tue, 05 Dec 2023 00:36:07 +0000
Message-ID: <272166.rc1414698252@nixpkgs.nixlore.dev>
In-Reply-To: <272166.rc1414696368@nixpkgs.nixlore.dev>
References: <272166@nixpkgs.nixlore.dev> <272166.rc1414696368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272166#discussion_r1414698252
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -133,6 +133,29 @@ self = stdenv.mkDerivation {
>  
>      ./opencl.patch
>      ./disk_cache-include-dri-driver-path-in-cache-key.patch
> +  ] ++ lib.optionals stdenv.isDarwin [

Right, this is understood. They still apply 6 months after, so I'm optimistic. I did ping the upstream issue, to help nudge things forward.
