From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docmost: init at 0.5.0
Date: Fri, 29 Nov 2024 11:48:57 +0000
Message-ID: <355762.rc1863406766@nixpkgs.nixlore.dev>
In-Reply-To: <355762.rc1857273909@nixpkgs.nixlore.dev>
References: <355762@nixpkgs.nixlore.dev> <355762.rc1857273909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355762#discussion_r1863406766
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docmost/bcrypt-lib.nix b/pkgs/by-name/do/docmost/bcrypt-lib.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  src = fetchzip {
> +    url = "https://github.com/kelektiv/node.bcrypt.js/releases/download/v${finalAttrs.version}/bcrypt_lib-v${finalAttrs.version}-napi-v3-${os}-${arch}-${libc}.tar.gz";
> +
> +    hash = hashes.${stdenv.hostPlatform.system};
> +  };
> +
> +  dontBuild = true;

If you push, ofborg will try to build it. I also don't have a Mac.
