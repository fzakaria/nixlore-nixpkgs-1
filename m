From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imfile: init at 1.1.0
Date: Sun, 26 May 2024 10:38:17 +0000
Message-ID: <314821.rc1615154796@nixpkgs.nixlore.dev>
In-Reply-To: <314821.patch.612f0d422f2b@nixpkgs.nixlore.dev>
References: <314821@nixpkgs.nixlore.dev> <314821.patch.612f0d422f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314821#discussion_r1615154796
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imfile/package.nix b/pkgs/by-name/im/imfile/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +, makeWrapper
> +, electron_30
> +}:
> +let
> +  pname = "imfile";
> +  version = "1.1.0";
> +
> +  buildUrl = version: arch: "https://github.com/imfile-io/imfile-desktop/releases/download/v${version}/imFile_${version}_${arch}.deb";

`version:` seems unnecessary here.
