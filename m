From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ieda: 0-unstable-2024-10-11 -> 0-unstable-2025-03-12
Date: Sun, 06 Apr 2025 13:38:55 +0000
Message-ID: <389235.rc2030155389@nixpkgs.nixlore.dev>
In-Reply-To: <389235.patch.68747609706a@nixpkgs.nixlore.dev>
References: <389235@nixpkgs.nixlore.dev> <389235.patch.68747609706a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389235#discussion_r2030155389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ieda/package.nix b/pkgs/by-name/ie/ieda/package.nix
> @@ -22,28 +24,34 @@
>    onnxruntime,
>  }:
>  let
> +  glog-lock = glog.overrideAttrs (oldAttrs: rec {

We normally name this glog'
