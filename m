From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: Split binaries into bin output
Date: Thu, 15 May 2025 18:26:24 +0000
Message-ID: <407391.rc2091751443@nixpkgs.nixlore.dev>
In-Reply-To: <407391.patch.586dcd2ac59b@nixpkgs.nixlore.dev>
References: <407391@nixpkgs.nixlore.dev> <407391.patch.586dcd2ac59b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407391#discussion_r2091751443
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libwacom/package.nix b/pkgs/by-name/li/libwacom/package.nix
> @@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    outputs = [
>      "out"
> +    "bin"

Do we need separate `bin` output in addition to `out`?
