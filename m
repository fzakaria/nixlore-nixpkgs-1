From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-brother-dcp1610wlpr: init at 3.0.1-1
Date: Thu, 30 Jan 2025 19:48:16 +0000
Message-ID: <378091.rc1936193341@nixpkgs.nixlore.dev>
In-Reply-To: <378091.rc1936173029@nixpkgs.nixlore.dev>
References: <378091@nixpkgs.nixlore.dev> <378091.rc1936173029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378091#discussion_r1936193341
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcp1610wlpr/package.nix b/pkgs/by-name/cu/cups-brother-dcp1610wlpr/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +      }
> +  '';
> +
> +  meta = {
> +    homepage = "http://www.brother.com/";
> +    description = "Brother DCP-1610W printer driver";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.unfree;

The cups wrapper package is licensed under the GPL 2 license.
