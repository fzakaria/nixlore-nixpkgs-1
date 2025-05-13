From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 13 May 2025 12:01:07 +0000
Message-ID: <406725.rc2086652118@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2086492215@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2086492215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2086652118
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,112 @@
> +{
> +  pkgs,
> +  system ? stdenv.hostPlatform.system,

Yes, that I have seen, thank you :)

There's no need to have it there, move it inside the derivation, don't expose `system` as parameter.
