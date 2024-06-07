From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: init at 0.3.2-rc.0
Date: Fri, 07 Jun 2024 22:04:04 +0000
Message-ID: <316309.rc1631740888@nixpkgs.nixlore.dev>
In-Reply-To: <316309.rc1631681773@nixpkgs.nixlore.dev>
References: <316309@nixpkgs.nixlore.dev> <316309.rc1631681773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316309#discussion_r1631740888
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedimint/package.nix b/pkgs/by-name/fe/fedimint/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  PROTOC = "${protobuf}/bin/protoc";
> +  PROTOC_INCLUDE = "${protobuf}/include";
> +  OPENSSL_DIR = "${openssl.dev}";
> +  LIBCLANG_PATH = "${libclang.lib}/lib";
> +
> +
> +  # currently broken, will require some upstream fixes

Small fix for a lack of HOME, but I need to find the time to verify. I'm also not sure how valuable is running our unit-tests in nixpkgs at all. We have a whole test suite with integration and e2e tests, and our unit-tests are comparatively low value in a grand scheme of things.
