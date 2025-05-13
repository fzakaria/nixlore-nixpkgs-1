From: "alexandre-ros" <alexandre-ros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpkcs11-dnie: init at 1.6.8-1
Date: Tue, 13 May 2025 09:13:44 +0000
Message-ID: <405382.rc2086327877@nixpkgs.nixlore.dev>
In-Reply-To: <405382.rc2085759364@nixpkgs.nixlore.dev>
References: <405382@nixpkgs.nixlore.dev> <405382.rc2085759364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405382#discussion_r2086327877
X-GitHub-Login: alexandre-ros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpkcs11-dnie/package.nix b/pkgs/by-name/li/libpkcs11-dnie/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +  meta = {
> +    description = "PKCS#11 module for electronic identification with the Spanish DNIe";
> +    homepage = "https://www.dnielectronico.es/PortalDNIe/PRF1_Cons02.action?pag=REF_1112";
> +    maintainers = with lib.maintainers; [ alexland7219 ];
> +
> +    # Package is source-available (https://www.sede.fnmt.gob.es/stceres)
> +    license = lib.licenses.free;

Thanks for your input. I have emailed the publishers of the package for more information on licensing. I will get back and make the necessary changes after receiving an answer.
