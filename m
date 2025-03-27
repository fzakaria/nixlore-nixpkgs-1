From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: init at 4.4.2
Date: Thu, 27 Mar 2025 00:30:40 +0000
Message-ID: <391455.rc2015172062@nixpkgs.nixlore.dev>
In-Reply-To: <391455.patch.7a8f7eaaef4b@nixpkgs.nixlore.dev>
References: <391455@nixpkgs.nixlore.dev> <391455.patch.7a8f7eaaef4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391455#discussion_r2015172062
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ln -s ${openssl.out}/lib/libcrypto.so.3 $out/libcrypto.so.3
> +    ln -s ${openssl.out}/lib/libssl.so.3 $out/libssl.so.3
> +    ln -s ${xcb-util-cursor.out}/lib/libxcb-cursor.so.0 $out/libxcb-cursor.so.0
> +  '';
> +
> +  meta = {
> +    description = "A CLI/GUI tool to create, read, and write several pack file formats.";
> +    homepage = "https://github.com/craftablescience/VPKEdit";

Its good practice to include the changelog so people can observe the diffrences in a new version with ease.
```suggestion
    homepage = "https://github.com/craftablescience/VPKEdit";
    changelog = "https://github.com/craftablescience/VPKEdit/releases/tag/v${finalAttrs.version}";
```
