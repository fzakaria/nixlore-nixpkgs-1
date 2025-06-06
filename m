From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelife-label-printer: 1.2.1 -> 2.0.0
Date: Fri, 06 Jun 2025 14:11:46 +0000
Message-ID: <413618.rc2132277177@nixpkgs.nixlore.dev>
In-Reply-To: <413618.rc2132164106@nixpkgs.nixlore.dev>
References: <413618@nixpkgs.nixlore.dev> <413618.rc2132164106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413618#discussion_r2132277177
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labelife-label-printer/package.nix b/pkgs/by-name/la/labelife-label-printer/package.nix
> @@ -1,33 +1,49 @@
> [...]
> +    }
> +    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
>  
> -  src = fetchurl {
> -    url = "https://oss.saas.aimocloud.com/saas/Lablife/bag/LabelPrinter-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-twnIFMBMyEM3xGlsuk3763C3emz3mgpEnlfvnL0XRWw=";
> +  src = fetchzip {
> +    url = "https://oss.qu-in.ltd/Labelife/Label_Printer_Driver_Linux.zip";

Same link as the `downloadPage` https://labelife.net/#/chart
