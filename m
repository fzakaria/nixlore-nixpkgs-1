From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_201601w: init at 1.0.1
Date: Thu, 06 Jun 2024 12:39:22 +0000
Message-ID: <316496.rc1629463005@nixpkgs.nixlore.dev>
In-Reply-To: <316496.patch.2e424ba4db52@nixpkgs.nixlore.dev>
References: <316496@nixpkgs.nixlore.dev> <316496.patch.2e424ba4db52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316496#discussion_r1629463005
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson_201601w/package.nix b/pkgs/by-name/ep/epson_201601w/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +          drivers = [ pkgs.epson_201601w ];
> +        };
> +
> +      Note: Consider to use epson-201401w > L310 Driver if you have color/resolution issues
> +    '';
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = with lib.licenses; [
> +      lgpl21

Well, reading the license it should be lgpl21Only, lgpl21 is deprecated
