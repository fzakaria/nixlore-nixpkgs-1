From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: init at 1.11.5
Date: Fri, 02 Feb 2024 18:04:21 +0000
Message-ID: <271496.rc1476491831@nixpkgs.nixlore.dev>
In-Reply-To: <271496.rc1474938628@nixpkgs.nixlore.dev>
References: <271496@nixpkgs.nixlore.dev> <271496.rc1474938628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271496#discussion_r1476491831
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +    cp -r target/release/bundle/deb/surrealist_${version}_*/data/usr/share $out
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/surrealist" --set WEBKIT_DISABLE_COMPOSITING_MODE 1
> +  '';
> +
> +  meta = with lib; {

Done :+1:
