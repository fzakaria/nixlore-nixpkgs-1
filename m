From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracker-miners: 3.7.2 -> 3.7.3
Date: Thu, 16 May 2024 17:32:47 +0000
Message-ID: <312232.rc1603772669@nixpkgs.nixlore.dev>
In-Reply-To: <312232.patch.f8d5af455807@nixpkgs.nixlore.dev>
References: <312232@nixpkgs.nixlore.dev> <312232.patch.f8d5af455807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312232#discussion_r1603772669
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracker-miners/package.nix b/pkgs/by-name/tr/tracker-miners/package.nix
> @@ -130,15 +130,15 @@ stdenv.mkDerivation rec {
>  
>    passthru = {
>      updateScript = gnome.updateScript {
> -      packageName = pname;
> +      packageName = finalAttrs.pname;

We tend to hardcode this value as well.
