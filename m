From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] added drivers for the Brother MFC-9130CW
Date: Mon, 04 Mar 2024 18:51:42 +0000
Message-ID: <293304.rc1511620083@nixpkgs.nixlore.dev>
In-Reply-To: <293304.r1915058131@nixpkgs.nixlore.dev>
References: <293304@nixpkgs.nixlore.dev> <293304.r1915058131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293304#discussion_r1511620083
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfc9130cwlpr/default.nix b/pkgs/misc/cups/drivers/mfc9130cwlpr/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Brother MFC-9130CW LPR printer driver";
> +    homepage = "http://www.brother.com/";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ hexa ];

```suggestion
    maintainers = with maintainers; [ ];
```
