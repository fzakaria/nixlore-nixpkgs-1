From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Mon, 01 Jul 2024 03:50:23 +0000
Message-ID: <310138.rc1660419016@nixpkgs.nixlore.dev>
In-Reply-To: <310138.patch.cffcb2db7995@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.patch.cffcb2db7995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1660419016
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openxr-ultraleap-layer/package.nix b/pkgs/by-name/op/openxr-ultraleap-layer/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --replace-fail \
> +        "/usr/lib/openxr-layer-ultraleap/libUltraleapHandTracking.so.1.6.5.0" \
> +        "$out/lib/libUltraleapHandTracking.so.1.6.5.0"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

There's a `with lib;` here too!
