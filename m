From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surrealist: init at 1.11.5
Date: Thu, 01 Feb 2024 18:37:43 +0000
Message-ID: <271496.rc1474938628@nixpkgs.nixlore.dev>
In-Reply-To: <271496.patch.f7feb162fcaa@nixpkgs.nixlore.dev>
References: <271496@nixpkgs.nixlore.dev> <271496.patch.f7feb162fcaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271496#discussion_r1474938628
X-GitHub-Login: drupol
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

Sort `meta` attributes alphabetically
