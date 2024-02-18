From: "YvesStraten" <YvesStraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skimpdf: init at 1.7.2
Date: Sun, 18 Feb 2024 01:25:23 +0000
Message-ID: <277052.rc1493517213@nixpkgs.nixlore.dev>
In-Reply-To: <277052.rc1493358473@nixpkgs.nixlore.dev>
References: <277052@nixpkgs.nixlore.dev> <277052.rc1493358473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277052#discussion_r1493517213
X-GitHub-Login: YvesStraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skimpdf/package.nix b/pkgs/by-name/sk/skimpdf/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +, lib
> +, undmg
> +, fetchurl
> +,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "Skim";
> +  version = "1.6.21";

The new version will be added in a new pr, like nixpkgs wants it to be
