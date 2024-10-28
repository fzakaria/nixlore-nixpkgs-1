From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcl5750dw: init at 3.5.1-1
Date: Mon, 28 Oct 2024 01:32:33 +0000
Message-ID: <277781.rc1818266077@nixpkgs.nixlore.dev>
In-Reply-To: <277781.patch.bf6e2e97239b@nixpkgs.nixlore.dev>
References: <277781@nixpkgs.nixlore.dev> <277781.patch.bf6e2e97239b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277781#discussion_r1818266077
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfcl5750dw/package.nix b/pkgs/by-name/mf/mfcl5750dw/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    dpkg
> +    makeWrapper
> +    autoPatchelfHook
> +  ];
> +  buildInputs = [ perl ];
> +
> +  src = fetchurl {
> +    url = "https://download.brother.com/welcome/dlf102614/mfcl5750dwcupswrapper-${version}.i386.deb";

Can I confirm that fetching the `i386` version is correct for all the arches?
