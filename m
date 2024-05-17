From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracker-miners: 3.7.2 -> 3.7.3
Date: Fri, 17 May 2024 14:39:03 +0000
Message-ID: <312232.rc1605120271@nixpkgs.nixlore.dev>
In-Reply-To: <312232.rc1603772669@nixpkgs.nixlore.dev>
References: <312232@nixpkgs.nixlore.dev> <312232.rc1603772669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312232#discussion_r1605120271
X-GitHub-Login: JohnRTitor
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

Done, thanks!
