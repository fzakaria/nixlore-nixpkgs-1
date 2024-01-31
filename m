From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Wed, 31 Jan 2024 21:48:22 +0000
Message-ID: <284010.rc1473508511@nixpkgs.nixlore.dev>
In-Reply-To: <284010.rc1468820597@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev> <284010.rc1468820597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#discussion_r1473508511
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    curl
> +    pkg-config
> +    protobuf
> +    rustPlatform.bindgenHook
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    xcbuild.xcrun

Cool ! Please, let me know about the following updates. Especially, if the next release ships all the required patches for us to be able to package :)

Thanks for the involvement !
