From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dleyna: 0.7.0 -> 0.8.3
Date: Mon, 21 Apr 2025 15:40:40 +0000
Message-ID: <400157.rc2052624175@nixpkgs.nixlore.dev>
In-Reply-To: <400157.rc2052127913@nixpkgs.nixlore.dev>
References: <400157@nixpkgs.nixlore.dev> <400157.rc2052127913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400157#discussion_r2052624175
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dl/dleyna-core/package.nix b/pkgs/by-name/dl/dleyna-core/package.nix
> @@ -1,53 +0,0 @@
> [...]
> -
> -  nativeBuildInputs = [
> -    meson
> -    ninja
> -    pkg-config
> -  ];
> -
> -  propagatedBuildInputs = [

Wait why would this need to propagate? previously, -core  propagated because it was needed for renderer/server. However, now that it is all combined and built all at once, i don't see the need for the propagation anymore
