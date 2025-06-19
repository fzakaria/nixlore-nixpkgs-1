From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioq3-shareware: init
Date: Thu, 19 Jun 2025 12:17:15 +0000
Message-ID: <417792.rc2156879414@nixpkgs.nixlore.dev>
In-Reply-To: <417792.patch.ac370e2cb75a@nixpkgs.nixlore.dev>
References: <417792@nixpkgs.nixlore.dev> <417792.patch.ac370e2cb75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417792#discussion_r2156879414
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/ioq3-shareware/package.nix b/pkgs/by-name/io/ioq3-shareware/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  postInstall =
> +    old.postInstall
> +    + ''
> +      ln -s ${assets}/share/ioquake3/baseq3/* $out/share/ioquake3/baseq3/
> +      ln -s ${./LICENSE} $out/share/ioquake3/baseq3/LICENSE
> +    '';
> +  meta = {
> +    license = lib.licenses.quake3-point-release-eula;

see above
