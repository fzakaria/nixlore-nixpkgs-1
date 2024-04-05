From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsun: init at 5.0.12
Date: Fri, 05 Apr 2024 07:34:14 +0000
Message-ID: <299451.rc1553082148@nixpkgs.nixlore.dev>
In-Reply-To: <299451.rc1552707517@nixpkgs.nixlore.dev>
References: <299451@nixpkgs.nixlore.dev> <299451.rc1552707517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299451#discussion_r1553082148
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upsun/package.nix b/pkgs/by-name/up/upsun/package.nix
> @@ -0,0 +1,34 @@
> +{ stdenvNoCC, lib, fetchurl }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "upsun";
> +  version = "5.0.12";
> +
> +src = {

Opps sorry about that
