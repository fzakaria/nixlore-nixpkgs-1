From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoho-mail-desktop: init at 1.7.1
Date: Fri, 27 Dec 2024 15:02:18 +0000
Message-ID: <364133.rc1898562789@nixpkgs.nixlore.dev>
In-Reply-To: <364133.patch.d03158154119@nixpkgs.nixlore.dev>
References: <364133@nixpkgs.nixlore.dev> <364133.patch.d03158154119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364133#discussion_r1898562789
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail-desktop/package.nix b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = {
> +    description = "Zoho Mail Desktop Lite client";
> +    homepage = "https://www.zoho.com/mail/desktop/";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ juliuskreutz ];
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

`sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];`
