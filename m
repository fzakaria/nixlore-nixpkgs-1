From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add drivers/brother/dcpt500w printer driver
Date: Fri, 04 Jul 2025 17:12:43 +0000
Message-ID: <393446.rc2185804022@nixpkgs.nixlore.dev>
In-Reply-To: <393446.patch.33277116a1be@nixpkgs.nixlore.dev>
References: <393446@nixpkgs.nixlore.dev> <393446.patch.33277116a1be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393446#discussion_r2185804022
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/dcpt500w/default.nix b/pkgs/misc/cups/drivers/brother/dcpt500w/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    meta = with lib; {
> +      homepage = "http://www.brother.com/";
> +      description = "Brother ${model} printer CUPS wrapper driver";
> +      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +      license = licenses.unfree;
> +      platforms = platforms.linux;
> +      downloadPage = "https://support.brother.com/g/b/downloadhowto.aspx?c=br&lang=pt&prod=dcpt500w_all&os=128&dlid=dlf101957_000&flang=4&type3=561";
> +      maintainers = with maintainers; [ pshirshov ];

You literally copied another derivation *including its maintainer*.

That won't fly.

If you add a new package, you'll need to maintain it yourself.
