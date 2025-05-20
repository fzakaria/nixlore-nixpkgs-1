From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix build failure when building in vm
Date: Tue, 20 May 2025 09:48:02 +0000
Message-ID: <408932.rc2097526280@nixpkgs.nixlore.dev>
In-Reply-To: <408932.rc2097243091@nixpkgs.nixlore.dev>
References: <408932@nixpkgs.nixlore.dev> <408932.rc2097243091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408932#discussion_r2097526280
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -392,6 +392,7 @@ rec {
>  
>        postMount = ''
>          echo "Packing raw image..."
> +        mkdir $out

Done
