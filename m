From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: 0.4.5 -> 0.5.0
Date: Thu, 17 Apr 2025 21:57:41 +0000
Message-ID: <398018.rc2049698843@nixpkgs.nixlore.dev>
In-Reply-To: <398018.rc2048423735@nixpkgs.nixlore.dev>
References: <398018@nixpkgs.nixlore.dev> <398018.rc2048423735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398018#discussion_r2049698843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -89,35 +84,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  doCheck = true;
> -  checkPhase = ''
> -    runHook preCheck
> -    ./xmpp-vala-test
> -    ./signal-protocol-vala-test
> -    runHook postCheck
> -  '';

Need to set doCheck = true and then meson check is run.
