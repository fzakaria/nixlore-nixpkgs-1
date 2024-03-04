From: "CleverCompiler" <CleverCompiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] added drivers for the Brother MFC-9130CW
Date: Mon, 04 Mar 2024 20:43:46 +0000
Message-ID: <293304.rc1511767640@nixpkgs.nixlore.dev>
In-Reply-To: <293304.rc1511619543@nixpkgs.nixlore.dev>
References: <293304@nixpkgs.nixlore.dev> <293304.rc1511619543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293304#discussion_r1511767640
X-GitHub-Login: CleverCompiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfc9130cwcupswrapper/default.nix b/pkgs/misc/cups/drivers/mfc9130cwcupswrapper/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Brother MFC-9130CW CUPS wrapper driver";
> +    homepage = "http://www.brother.com/";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ hexa ];

oops,  Sorry I used your package as a template.  I've updated the maintainer to be me.
