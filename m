From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmputil: init at 0.1.3
Date: Wed, 25 Dec 2024 04:11:06 +0000
Message-ID: <367176.rc1897088192@nixpkgs.nixlore.dev>
In-Reply-To: <367176.patch.cbcd3121c93c@nixpkgs.nixlore.dev>
References: <367176@nixpkgs.nixlore.dev> <367176.patch.cbcd3121c93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367176#discussion_r1897088192
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmputil/package.nix b/pkgs/by-name/bm/bmputil/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    install -m 444 ${./.}/50-blackmagic.conf $out/lib/udev/rules.d/
> +  '';
> +
> +  meta = {
> +    description = "Black Magic Probe Firmware Manager";
> +    homepage = "https://github.com/blackmagic-debug/bmputil";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.shimun ];

Missing `meta.mainProgram`?
